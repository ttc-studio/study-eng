import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme.dart';
import '../../widgets/banner_ad_widget.dart';

class StudyResultScreen extends StatelessWidget {
  final int knownCount;
  final int unknownCount;

  const StudyResultScreen({
    super.key,
    required this.knownCount,
    required this.unknownCount,
  });

  @override
  Widget build(BuildContext context) {
    final total = knownCount + unknownCount;
    final ratio = total == 0 ? 0.0 : knownCount / total;

    return Scaffold(
      appBar: AppBar(title: const Text('학습 완료!')),
      body: Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    ratio >= 0.8 ? '🎉 훌륭해요!' : ratio >= 0.5 ? '👍 잘했어요!' : '💪 다시 도전해요!',
                    style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: AppTheme.textPrimary),
                  ),
                  const SizedBox(height: 32),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _ResultCard(label: '알아요', count: knownCount, color: AppTheme.success),
                      const SizedBox(width: 16),
                      _ResultCard(label: '몰라요', count: unknownCount, color: AppTheme.primary),
                    ],
                  ),
                  const SizedBox(height: 40),
                  ElevatedButton(
                    onPressed: () => context.go('/study'),
                    child: const Text('다시 학습하기'),
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton(
                    onPressed: () => context.go('/'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppTheme.textPrimary,
                      minimumSize: const Size(double.infinity, 52),
                      side: const BorderSide(color: AppTheme.surface),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: const Text('홈으로'),
                  ),
                ],
              ),
            ),
          ),
          const BannerAdWidget(),
        ],
      ),
    );
  }
}

class _ResultCard extends StatelessWidget {
  final String label;
  final int count;
  final Color color;

  const _ResultCard({required this.label, required this.count, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 20),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.5)),
      ),
      child: Column(
        children: [
          Text('$count', style: TextStyle(color: color, fontSize: 36, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text(label, style: const TextStyle(color: AppTheme.textSecondary, fontSize: 14)),
        ],
      ),
    );
  }
}
