import 'package:flutter/material.dart';
import '../../core/theme.dart';
import '../../domain/entities/word.dart';
import '../../domain/entities/word_progress.dart';

class WordListItem extends StatelessWidget {
  final Word word;
  final WordProgress? progress;
  final VoidCallback? onTap;

  const WordListItem({
    super.key,
    required this.word,
    required this.progress,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isKnown = progress?.isKnown ?? false;
    final hasStudied = progress != null;

    Color borderColor;
    Widget statusIcon;

    if (!hasStudied) {
      borderColor = Colors.grey.shade700;
      statusIcon = const Icon(Icons.remove, color: Colors.grey, size: 20);
    } else if (isKnown) {
      borderColor = AppTheme.success;
      statusIcon = const Icon(Icons.check_circle, color: AppTheme.success, size: 20);
    } else {
      borderColor = AppTheme.primary;
      statusIcon = const Icon(Icons.cancel, color: AppTheme.primary, size: 20);
    }

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: AppTheme.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border(left: BorderSide(color: borderColor, width: 3)),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    word.english,
                    style: const TextStyle(
                      color: AppTheme.textPrimary,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    word.korean,
                    style: const TextStyle(
                      color: AppTheme.textSecondary,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
            statusIcon,
          ],
        ),
      ),
    );
  }
}
