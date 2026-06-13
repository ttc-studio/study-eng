import 'package:hive_flutter/hive_flutter.dart';
import '../../domain/entities/word_progress.dart';
import '../models/word_progress_model.dart';

class ProgressRepository {
  static const _boxName = 'word_progress';

  Box<WordProgressModel> get _box => Hive.box<WordProgressModel>(_boxName);

  static Future<void> openBox() async {
    await Hive.openBox<WordProgressModel>(_boxName);
  }

  Map<String, WordProgress> getAll() {
    return {
      for (final model in _box.values) model.wordId: model.toEntity(),
    };
  }

  Future<void> save(WordProgress progress) async {
    final model = WordProgressModel.fromEntity(progress);
    await _box.put(progress.wordId, model);
  }

  Future<void> saveAll(List<WordProgress> progresses) async {
    final map = {for (final p in progresses) p.wordId: WordProgressModel.fromEntity(p)};
    await _box.putAll(map);
  }
}
