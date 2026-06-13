import 'package:hive/hive.dart';

part 'app_settings_model.g.dart';

@HiveType(typeId: 2)
class AppSettingsModel extends HiveObject {
  @HiveField(0)
  int dailyGoal;

  @HiveField(1)
  DateTime? lastStudyDate;

  AppSettingsModel({this.dailyGoal = 20, this.lastStudyDate});
}
