import 'package:flutter_test/flutter_test.dart';
import 'package:vocab_app/domain/entities/word_progress.dart';
import 'package:vocab_app/domain/usecases/record_progress.dart';

void main() {
  late RecordProgress usecase;
  setUp(() => usecase = RecordProgress());

  test('새 단어 틀렸을 때 wrongCount=1, studyCount=1', () {
    final result = usecase(wordId: 'abc', existing: null, isKnown: false);
    expect(result.wordId, 'abc');
    expect(result.isKnown, false);
    expect(result.wrongCount, 1);
    expect(result.studyCount, 1);
  });

  test('새 단어 맞았을 때 wrongCount=0, isKnown=true', () {
    final result = usecase(wordId: 'abc', existing: null, isKnown: true);
    expect(result.isKnown, true);
    expect(result.wrongCount, 0);
    expect(result.studyCount, 1);
  });

  test('기존 단어 틀리면 wrongCount 증가', () {
    final existing = WordProgress(wordId: 'abc', isKnown: false, wrongCount: 2, studyCount: 3);
    final result = usecase(wordId: 'abc', existing: existing, isKnown: false);
    expect(result.wrongCount, 3);
    expect(result.studyCount, 4);
    expect(result.isKnown, false);
  });

  test('기존 단어 맞으면 isKnown=true, wrongCount 유지', () {
    final existing = WordProgress(wordId: 'abc', isKnown: false, wrongCount: 2, studyCount: 3);
    final result = usecase(wordId: 'abc', existing: existing, isKnown: true);
    expect(result.isKnown, true);
    expect(result.wrongCount, 2);
    expect(result.studyCount, 4);
  });

  test('lastStudied가 현재 시간으로 설정됨', () {
    final before = DateTime.now().subtract(const Duration(seconds: 1));
    final result = usecase(wordId: 'abc', existing: null, isKnown: true);
    expect(result.lastStudied!.isAfter(before), isTrue);
  });
}
