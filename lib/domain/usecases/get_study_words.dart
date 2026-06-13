import '../entities/word.dart';
import '../entities/word_progress.dart';

class GetStudyWords {
  List<Word> call({
    required List<Word> allWords,
    required Map<String, WordProgress> progressMap,
    required int count,
  }) {
    final unknown = allWords
        .where((w) => !(progressMap[w.id]?.isKnown ?? false))
        .toList()
      ..sort((a, b) =>
          _priority(progressMap[b.id]).compareTo(_priority(progressMap[a.id])));

    final known = allWords
        .where((w) => progressMap[w.id]?.isKnown == true)
        .toList()
      ..shuffle();

    final maxKnown = (count * 0.25).floor().clamp(0, known.length);
    final unknownCount = (count - maxKnown).clamp(0, unknown.length);
    final knownCount = (count - unknownCount).clamp(0, maxKnown);

    return [...unknown.take(unknownCount), ...known.take(knownCount)]
      ..shuffle();
  }

  int _priority(WordProgress? p) {
    if (p == null || p.studyCount == 0) return 1;
    if (!p.isKnown && p.wrongCount >= 3) return 3;
    if (!p.isKnown && p.wrongCount > 0) return 2;
    return 0;
  }
}
