import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/repositories/word_repository.dart';
import '../../domain/entities/word.dart';

final wordRepositoryProvider = Provider<WordRepository>((ref) => WordRepository());

final allWordsProvider = FutureProvider<List<Word>>((ref) {
  return ref.watch(wordRepositoryProvider).getAll();
});

final categoriesProvider = FutureProvider<List<String>>((ref) {
  return ref.watch(wordRepositoryProvider).getCategories();
});
