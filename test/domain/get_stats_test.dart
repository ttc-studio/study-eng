import 'package:flutter_test/flutter_test.dart';
import 'package:vocab_app/domain/entities/study_session.dart';
import 'package:vocab_app/domain/entities/word.dart';
import 'package:vocab_app/domain/entities/word_progress.dart';
import 'package:vocab_app/domain/usecases/get_stats.dart';

void main() {
  late GetStats usecase;

  final words = [
    const Word(id: '1', english: 'apple', korean: '사과', category: '음식'),
    const Word(id: '2', english: 'dog', korean: '개', category: '동물'),
    const Word(id: '3', english: 'cat', korean: '고양이', category: '동물'),
  ];

  setUp(() => usecase = GetStats());

  test('진도가 없으면 knownCount=0', () {
    final result = usecase(allWords: words, progressMap: {}, sessions: []);
    expect(result.knownCount, 0);
    expect(result.unknownCount, 3);
    expect(result.totalWords, 3);
  });

  test('아는 단어 수 정확히 계산', () {
    final progressMap = {
      '1': const WordProgress(wordId: '1', isKnown: true),
      '2': const WordProgress(wordId: '2', isKnown: false),
    };
    final result = usecase(allWords: words, progressMap: progressMap, sessions: []);
    expect(result.knownCount, 1);
    expect(result.unknownCount, 2);
  });

  test('카테고리별 통계 생성', () {
    final progressMap = {
      '2': const WordProgress(wordId: '2', isKnown: true),
    };
    final result = usecase(allWords: words, progressMap: progressMap, sessions: []);
    final animalStat = result.categoryStats.firstWhere((s) => s.category == '동물');
    expect(animalStat.total, 2);
    expect(animalStat.known, 1);
  });

  test('최근 세션 최대 7개', () {
    final sessions = List.generate(10, (i) => StudySession(
      id: '$i',
      date: DateTime.now().subtract(Duration(days: i)),
      wordsStudied: 10,
      knownCount: 8,
      unknownCount: 2,
      durationSeconds: 300,
    ));
    final result = usecase(allWords: words, progressMap: {}, sessions: sessions);
    expect(result.recentSessions.length, 7);
  });
}
