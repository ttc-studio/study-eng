import '../entities/study_session.dart';
import '../entities/word.dart';
import '../entities/word_progress.dart';

class CategoryStat {
  final String category;
  final int total;
  final int known;

  const CategoryStat({
    required this.category,
    required this.total,
    required this.known,
  });

  double get ratio => total == 0 ? 0.0 : known / total;
}

class AppStats {
  final int totalWords;
  final int knownCount;
  final int unknownCount;
  final List<CategoryStat> categoryStats;
  final List<StudySession> recentSessions;
  final int streakDays;

  const AppStats({
    required this.totalWords,
    required this.knownCount,
    required this.unknownCount,
    required this.categoryStats,
    required this.recentSessions,
    required this.streakDays,
  });
}

class GetStats {
  AppStats call({
    required List<Word> allWords,
    required Map<String, WordProgress> progressMap,
    required List<StudySession> sessions,
  }) {
    final knownCount = progressMap.values.where((p) => p.isKnown).length;

    final grouped = <String, List<Word>>{};
    for (final w in allWords) {
      grouped.putIfAbsent(w.category, () => []).add(w);
    }

    final categoryStats = grouped.entries.map((e) {
      final known = e.value.where((w) => progressMap[w.id]?.isKnown == true).length;
      return CategoryStat(category: e.key, total: e.value.length, known: known);
    }).toList()
      ..sort((a, b) => a.category.compareTo(b.category));

    final streak = _calcStreak(sessions);

    return AppStats(
      totalWords: allWords.length,
      knownCount: knownCount,
      unknownCount: allWords.length - knownCount,
      categoryStats: categoryStats,
      recentSessions: sessions.take(7).toList(),
      streakDays: streak,
    );
  }

  int _calcStreak(List<StudySession> sessions) {
    if (sessions.isEmpty) return 0;
    final sorted = [...sessions]..sort((a, b) => b.date.compareTo(a.date));
    int streak = 0;
    DateTime check = DateTime.now();
    for (final s in sorted) {
      final diff = check.difference(s.date).inDays;
      if (diff <= 1) {
        streak++;
        check = s.date.subtract(const Duration(days: 1));
      } else {
        break;
      }
    }
    return streak;
  }
}
