import 'package:hive/hive.dart';
import '../../domain/entities/word_progress.dart';

part 'word_progress_model.g.dart';

@HiveType(typeId: 0)
class WordProgressModel extends HiveObject {
  @HiveField(0)
  late String wordId;

  @HiveField(1)
  late bool isKnown;

  @HiveField(2)
  late int wrongCount;

  @HiveField(3)
  late int studyCount;

  @HiveField(4)
  DateTime? lastStudied;

  WordProgressModel({
    required this.wordId,
    required this.isKnown,
    required this.wrongCount,
    required this.studyCount,
    this.lastStudied,
  });

  WordProgress toEntity() => WordProgress(
        wordId: wordId,
        isKnown: isKnown,
        wrongCount: wrongCount,
        studyCount: studyCount,
        lastStudied: lastStudied,
      );

  factory WordProgressModel.fromEntity(WordProgress e) => WordProgressModel(
        wordId: e.wordId,
        isKnown: e.isKnown,
        wrongCount: e.wrongCount,
        studyCount: e.studyCount,
        lastStudied: e.lastStudied,
      );
}
