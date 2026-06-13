import '../entities/word_progress.dart';

class RecordProgress {
  WordProgress call({
    required String wordId,
    required WordProgress? existing,
    required bool isKnown,
  }) {
    if (existing == null) {
      return WordProgress(
        wordId: wordId,
        isKnown: isKnown,
        wrongCount: isKnown ? 0 : 1,
        studyCount: 1,
        lastStudied: DateTime.now(),
      );
    }
    return existing.copyWith(
      isKnown: isKnown,
      wrongCount: isKnown ? existing.wrongCount : existing.wrongCount + 1,
      studyCount: existing.studyCount + 1,
      lastStudied: DateTime.now(),
    );
  }
}
