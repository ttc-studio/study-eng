import 'package:hive_flutter/hive_flutter.dart';
import '../../domain/entities/study_session.dart';
import '../models/study_session_model.dart';

class SessionRepository {
  static const _boxName = 'study_sessions';

  Box<StudySessionModel> get _box => Hive.box<StudySessionModel>(_boxName);

  static Future<void> openBox() async {
    await Hive.openBox<StudySessionModel>(_boxName);
  }

  List<StudySession> getAll() {
    final sessions = _box.values.map((m) => m.toEntity()).toList();
    sessions.sort((a, b) => b.date.compareTo(a.date));
    return sessions;
  }

  Future<void> save(StudySession session) async {
    await _box.put(session.id, StudySessionModel.fromEntity(session));
  }
}
