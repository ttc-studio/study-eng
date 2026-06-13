import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme.dart';
import '../../../domain/usecases/get_stats.dart';
import '../../providers/progress_providers.dart';
import '../../providers/study_providers.dart';
import '../../providers/word_providers.dart';
import '../../widgets/banner_ad_widget.dart';

class StatsScreen extends ConsumerWidget {
  const StatsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final wordsAsync = ref.watch(allWordsProvider);
    final progressMap = ref.watch(progressMapProvider);
    final sessions = ref.watch(sessionsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('📊 통계')),
      body: Column(
        children: [
          Expanded(
            child: wordsAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Center(child: Text('$e')),
              data: (words) {
                final stats = GetStats()(
                  allWords: words,
                  progressMap: progressMap,
                  sessions: sessions,
                );

                return ListView(
                  padding: const EdgeInsets.all(20),
                  children: [
                    const _SectionTitle('전체 진도'),
                    const SizedBox(height: 12),
                    _ProgressBar(
                      label: '전체',
                      known: stats.knownCount,
                      total: stats.totalWords,
                      color: AppTheme.primary,
                    ),
                    const SizedBox(height: 24),
                    if (stats.streakDays > 0) ...[
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: const Color(0xFF1A1A0A),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.amber),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text('🔥', style: TextStyle(fontSize: 24)),
                            const SizedBox(width: 8),
                            Text(
                              '${stats.streakDays}일 연속 학습',
                              style: const TextStyle(color: Colors.amber, fontSize: 16, fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                    ],
                    const _SectionTitle('카테고리별 숙지율'),
                    const SizedBox(height: 12),
                    ...stats.categoryStats.map((s) => Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: _ProgressBar(
                            label: s.category,
                            known: s.known,
                            total: s.total,
                            color: AppTheme.success,
                          ),
                        )),
                    if (stats.recentSessions.isNotEmpty) ...[
                      const SizedBox(height: 24),
                      const _SectionTitle('최근 학습 기록'),
                      const SizedBox(height: 12),
                      ...stats.recentSessions.map((s) {
                        final date = '${s.date.month}/${s.date.day}';
                        return Container(
                          margin: const EdgeInsets.only(bottom: 8),
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                          decoration: BoxDecoration(
                            color: AppTheme.surface,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(date, style: const TextStyle(color: AppTheme.textSecondary)),
                              Text('${s.wordsStudied}단어',
                                  style: const TextStyle(color: AppTheme.textPrimary, fontWeight: FontWeight.bold)),
                              Text('✓${s.knownCount} ✗${s.unknownCount}',
                                  style: const TextStyle(color: AppTheme.textSecondary, fontSize: 12)),
                            ],
                          ),
                        );
                      }),
                    ],
                  ],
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

class _SectionTitle extends StatelessWidget {
  final String text;
  const _SectionTitle(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(color: AppTheme.textPrimary, fontSize: 16, fontWeight: FontWeight.bold),
    );
  }
}

class _ProgressBar extends StatelessWidget {
  final String label;
  final int known;
  final int total;
  final Color color;

  const _ProgressBar({required this.label, required this.known, required this.total, required this.color});

  @override
  Widget build(BuildContext context) {
    final ratio = total == 0 ? 0.0 : known / total;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: const TextStyle(color: AppTheme.textSecondary, fontSize: 13)),
            Text('$known / $total', style: const TextStyle(color: AppTheme.textSecondary, fontSize: 12)),
          ],
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: ratio,
            backgroundColor: AppTheme.surface,
            color: color,
            minHeight: 8,
          ),
        ),
      ],
    );
  }
}
