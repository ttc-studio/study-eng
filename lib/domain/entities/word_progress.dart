class WordProgress {
  final String wordId;
  final bool isKnown;
  final int wrongCount;
  final int studyCount;
  final DateTime? lastStudied;

  const WordProgress({
    required this.wordId,
    required this.isKnown,
    this.wrongCount = 0,
    this.studyCount = 0,
    this.lastStudied,
  });

  WordProgress copyWith({
    bool? isKnown,
    int? wrongCount,
    int? studyCount,
    DateTime? lastStudied,
  }) =>
      WordProgress(
        wordId: wordId,
        isKnown: isKnown ?? this.isKnown,
        wrongCount: wrongCount ?? this.wrongCount,
        studyCount: studyCount ?? this.studyCount,
        lastStudied: lastStudied ?? this.lastStudied,
      );
}
