import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme.dart';
import '../../../domain/usecases/get_stats.dart';
import '../../providers/progress_providers.dart';
import '../../providers/study_providers.dart';
import '../../providers/word_providers.dart';
import '../../widgets/banner_ad_widget.dart';
import '../../widgets/progress_ring.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final wordsAsync = ref.watch(allWordsProvider);
    final progressMap = ref.watch(progressMapProvider);
    final sessions = ref.watch(sessionsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('📚 초등 영단어 800')),
      body: Column(
        children: [
          Expanded(
            child: wordsAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Center(child: Text('오류: $e')),
              data: (words) {
                final stats = GetStats()(
                  allWords: words,
                  progressMap: progressMap,
                  sessions: sessions,
                );
                return SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      const SizedBox(height: 12),
                      ProgressRing(known: stats.knownCount, total: stats.totalWords, size: 140),
                      const SizedBox(height: 8),
                      Text(
                        '${(stats.totalWords == 0 ? 0 : stats.knownCount / stats.totalWords * 100).toStringAsFixed(0)}% 완료',
                        style: const TextStyle(color: AppTheme.primary, fontSize: 14, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 24),
                      Row(
                        children: [
                          _StatCard(label: '아는 단어', value: stats.knownCount, color: AppTheme.success),
                          const SizedBox(width: 12),
                          _StatCard(label: '모르는 단어', value: stats.unknownCount, color: AppTheme.primary),
                        ],
                      ),
                      const SizedBox(height: 16),
                      if (stats.streakDays > 0)
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: const Color(0xFF1A1A0A),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.amber),
                          ),
                          child: Text(
                            '🔥 ${stats.streakDays}일 연속 학습 중!',
                            textAlign: TextAlign.center,
                            style: const TextStyle(color: Colors.amber, fontSize: 15, fontWeight: FontWeight.bold),
                          ),
                        ),
                      const SizedBox(height: 24),
                      ElevatedButton(
                        onPressed: () => context.go('/study'),
                        child: const Text('🃏 오늘 학습 시작', style: TextStyle(fontSize: 16)),
                      ),
                      const SizedBox(height: 12),
                      OutlinedButton(
                        onPressed: () => context.go('/words'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppTheme.textPrimary,
                          minimumSize: const Size(double.infinity, 52),
                          side: const BorderSide(color: AppTheme.surface),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        child: const Text('📖 단어장 보기'),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          const BannerAdWidget(),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final int value;
  final Color color;

  const _StatCard({required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppTheme.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withOpacity(0.5)),
        ),
        child: Column(
          children: [
            Text('$value', style: TextStyle(color: color, fontSize: 28, fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text(label, style: const TextStyle(color: AppTheme.textSecondary, fontSize: 12)),
          ],
        ),
      ),
    );
  }
}
