import 'package:flutter_test/flutter_test.dart';
import 'package:vocab_app/domain/entities/word.dart';
import 'package:vocab_app/domain/entities/word_progress.dart';
import 'package:vocab_app/domain/usecases/get_study_words.dart';

void main() {
  late GetStudyWords usecase;

  final words = List.generate(
    10,
    (i) => Word(id: '$i', english: 'word$i', korean: '단어$i', category: '기타'),
  );

  setUp(() => usecase = GetStudyWords());

  test('정확히 count 개수 반환', () {
    final result = usecase(allWords: words, progressMap: {}, count: 5);
    expect(result.length, 5);
  });

  test('count가 단어 수보다 크면 전체 반환', () {
    final result = usecase(allWords: words.sublist(0, 3), progressMap: {}, count: 10);
    expect(result.length, 3);
  });

  test('wrongCount 높은 단어가 결과에 포함됨', () {
    final progressMap = {
      '0': WordProgress(wordId: '0', isKnown: false, wrongCount: 5, studyCount: 5),
    };
    final result = usecase(allWords: words.sublist(0, 5), progressMap: progressMap, count: 3);
    expect(result.any((w) => w.id == '0'), isTrue);
  });

  test('아는 단어는 결과의 최대 25% 이내', () {
    final progressMap = {
      for (int i = 0; i < 8; i++)
        '$i': WordProgress(wordId: '$i', isKnown: true, wrongCount: 0, studyCount: 3),
    };
    final result = usecase(allWords: words, progressMap: progressMap, count: 10);
    final knownCount = result.where((w) => progressMap[w.id]?.isKnown == true).length;
    expect(knownCount, lessThanOrEqualTo(3));
  });

  test('모르는 단어만 있을 때 count개 반환', () {
    final result = usecase(allWords: words, progressMap: {}, count: 5);
    expect(result.length, 5);
  });
}
