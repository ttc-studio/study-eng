class StudySession {
  final String id;
  final DateTime date;
  final int wordsStudied;
  final int knownCount;
  final int unknownCount;
  final int durationSeconds;

  const StudySession({
    required this.id,
    required this.date,
    required this.wordsStudied,
    required this.knownCount,
    required this.unknownCount,
    required this.durationSeconds,
  });
}
