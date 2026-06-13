import 'package:hive/hive.dart';
import '../../domain/entities/study_session.dart';

part 'study_session_model.g.dart';

@HiveType(typeId: 1)
class StudySessionModel extends HiveObject {
  @HiveField(0)
  late String id;

  @HiveField(1)
  late DateTime date;

  @HiveField(2)
  late int wordsStudied;

  @HiveField(3)
  late int knownCount;

  @HiveField(4)
  late int unknownCount;

  @HiveField(5)
  late int durationSeconds;

  StudySessionModel({
    required this.id,
    required this.date,
    required this.wordsStudied,
    required this.knownCount,
    required this.unknownCount,
    required this.durationSeconds,
  });

  StudySession toEntity() => StudySession(
        id: id,
        date: date,
        wordsStudied: wordsStudied,
        knownCount: knownCount,
        unknownCount: unknownCount,
        durationSeconds: durationSeconds,
      );

  factory StudySessionModel.fromEntity(StudySession e) => StudySessionModel(
        id: e.id,
        date: e.date,
        wordsStudied: e.wordsStudied,
        knownCount: e.knownCount,
        unknownCount: e.unknownCount,
        durationSeconds: e.durationSeconds,
      );
}
