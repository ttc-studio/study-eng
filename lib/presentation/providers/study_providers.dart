import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/repositories/session_repository.dart';
import '../../domain/entities/study_session.dart';
import '../../domain/entities/word.dart';
import '../../domain/usecases/get_study_words.dart';
import 'progress_providers.dart';
import 'word_providers.dart';

final sessionRepositoryProvider = Provider<SessionRepository>(
  (ref) => SessionRepository(),
);

final sessionsProvider =
    StateNotifierProvider<SessionNotifier, List<StudySession>>((ref) {
  final repo = ref.watch(sessionRepositoryProvider);
  return SessionNotifier(repo);
});

class SessionNotifier extends StateNotifier<List<StudySession>> {
  final SessionRepository _repo;
  SessionNotifier(this._repo) : super(_repo.getAll());

  Future<void> add(StudySession session) async {
    await _repo.save(session);
    state = [session, ...state];
  }
}

final studyWordsProvider = FutureProvider.family<List<Word>, int>((ref, count) async {
  final words = await ref.watch(allWordsProvider.future);
  final progressMap = ref.watch(progressMapProvider);
  return GetStudyWords()(allWords: words, progressMap: progressMap, count: count);
});
