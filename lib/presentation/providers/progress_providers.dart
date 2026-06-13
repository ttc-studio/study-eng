import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/repositories/progress_repository.dart';
import '../../domain/entities/word_progress.dart';

final progressRepositoryProvider = Provider<ProgressRepository>(
  (ref) => ProgressRepository(),
);

final progressMapProvider =
    StateNotifierProvider<ProgressNotifier, Map<String, WordProgress>>((ref) {
  final repo = ref.watch(progressRepositoryProvider);
  return ProgressNotifier(repo);
});

class ProgressNotifier extends StateNotifier<Map<String, WordProgress>> {
  final ProgressRepository _repo;

  ProgressNotifier(this._repo) : super(_repo.getAll());

  Future<void> update(WordProgress progress) async {
    await _repo.save(progress);
    state = {...state, progress.wordId: progress};
  }
}
