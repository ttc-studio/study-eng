import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants.dart';
import '../../../core/theme.dart';
import '../../../domain/entities/word.dart';
import '../../../domain/usecases/record_progress.dart';
import '../../providers/progress_providers.dart';
import '../../providers/word_providers.dart';
import '../../widgets/banner_ad_widget.dart';
import '../../widgets/flash_card.dart';

class StudyScreen extends ConsumerStatefulWidget {
  const StudyScreen({super.key});

  @override
  ConsumerState<StudyScreen> createState() => _StudyScreenState();
}

class _StudyScreenState extends ConsumerState<StudyScreen> {
  List<Word>? _studyWords;
  int _currentIndex = 0;
  int _knownCount = 0;
  int _unknownCount = 0;
  final _recordProgress = RecordProgress();

  @override
  void initState() {
    super.initState();
    _loadWords();
  }

  Future<void> _loadWords() async {
    final words = await ref.read(allWordsProvider.future);
    final progressMap = ref.read(progressMapProvider);
    // Prioritize unknown words, fill with known for review
    final unknown = words.where((w) => !(progressMap[w.id]?.isKnown ?? false)).toList()..shuffle(Random());
    final known = words.where((w) => progressMap[w.id]?.isKnown == true).toList()..shuffle(Random());
    const goal = AppConstants.defaultDailyGoal;
    final unknownCount = (goal * 0.8).ceil().clamp(0, unknown.length);
    final knownCount = (goal - unknownCount).clamp(0, known.length);
    final study = [...unknown.take(unknownCount), ...known.take(knownCount)]..shuffle(Random());
    if (mounted) setState(() => _studyWords = study.isEmpty ? words.take(goal).toList() : study);
  }

  void _onKnown() => _handleAnswer(true);
  void _onUnknown() => _handleAnswer(false);

  Future<void> _handleAnswer(bool isKnown) async {
    if (_studyWords == null) return;
    final word = _studyWords![_currentIndex];
    final progressMap = ref.read(progressMapProvider);
    final updated = _recordProgress(
      wordId: word.id,
      existing: progressMap[word.id],
      isKnown: isKnown,
    );
    await ref.read(progressMapProvider.notifier).update(updated);

    if (isKnown) {
      setState(() => _knownCount++);
    } else {
      setState(() => _unknownCount++);
    }

    if (_currentIndex + 1 >= _studyWords!.length) {
      if (mounted) {
        context.go('/study/result', extra: {'known': _knownCount, 'unknown': _unknownCount});
      }
    } else {
      setState(() => _currentIndex++);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_studyWords == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    if (_studyWords!.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text('학습')),
        body: const Center(child: Text('학습할 단어가 없습니다', style: TextStyle(color: AppTheme.textSecondary))),
      );
    }

    final total = _studyWords!.length;
    final current = _currentIndex + 1;

    return Scaffold(
      appBar: AppBar(
        title: Text('$current / $total'),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => context.go('/'),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: current / total,
                backgroundColor: AppTheme.surface,
                color: AppTheme.primary,
                minHeight: 6,
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: FlashCard(
                key: ValueKey(_studyWords![_currentIndex].id),
                word: _studyWords![_currentIndex],
                onKnown: _onKnown,
                onUnknown: _onUnknown,
              ),
            ),
          ),
          const BannerAdWidget(),
        ],
      ),
    );
  }
}
