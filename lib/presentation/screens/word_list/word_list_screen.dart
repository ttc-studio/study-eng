import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme.dart';
import '../../providers/progress_providers.dart';
import '../../providers/word_providers.dart';
import '../../widgets/banner_ad_widget.dart';
import '../../widgets/word_list_item.dart';

enum WordFilter { all, known, unknown }

class WordListScreen extends ConsumerStatefulWidget {
  const WordListScreen({super.key});

  @override
  ConsumerState<WordListScreen> createState() => _WordListScreenState();
}

class _WordListScreenState extends ConsumerState<WordListScreen> {
  WordFilter _filter = WordFilter.all;
  String _selectedCategory = '전체';
  String _searchQuery = '';

  @override
  Widget build(BuildContext context) {
    final wordsAsync = ref.watch(allWordsProvider);
    final categoriesAsync = ref.watch(categoriesProvider);
    final progressMap = ref.watch(progressMapProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('📖 단어장')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: TextField(
              onChanged: (v) => setState(() => _searchQuery = v.toLowerCase()),
              style: const TextStyle(color: AppTheme.textPrimary),
              decoration: InputDecoration(
                hintText: '단어 검색...',
                hintStyle: const TextStyle(color: AppTheme.textSecondary),
                prefixIcon: const Icon(Icons.search, color: AppTheme.textSecondary),
                filled: true,
                fillColor: AppTheme.surface,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 36,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                _FilterChip(label: '전체', selected: _filter == WordFilter.all && _selectedCategory == '전체', onTap: () => setState(() { _filter = WordFilter.all; _selectedCategory = '전체'; })),
                const SizedBox(width: 6),
                _FilterChip(label: '모르는', selected: _filter == WordFilter.unknown, onTap: () => setState(() { _filter = WordFilter.unknown; _selectedCategory = '전체'; })),
                const SizedBox(width: 6),
                _FilterChip(label: '아는', selected: _filter == WordFilter.known, onTap: () => setState(() { _filter = WordFilter.known; _selectedCategory = '전체'; })),
                const SizedBox(width: 6),
                categoriesAsync.when(
                  loading: () => const SizedBox.shrink(),
                  error: (_, __) => const SizedBox.shrink(),
                  data: (cats) => Row(
                    children: cats.map((cat) => Padding(
                      padding: const EdgeInsets.only(right: 6),
                      child: _FilterChip(
                        label: cat,
                        selected: _selectedCategory == cat,
                        onTap: () => setState(() {
                          _selectedCategory = _selectedCategory == cat ? '전체' : cat;
                          _filter = WordFilter.all;
                        }),
                      ),
                    )).toList(),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: wordsAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Center(child: Text('$e')),
              data: (words) {
                final filtered = words.where((w) {
                  if (_searchQuery.isNotEmpty &&
                      !w.english.toLowerCase().contains(_searchQuery) &&
                      !w.korean.contains(_searchQuery)) return false;
                  if (_selectedCategory != '전체' && w.category != _selectedCategory) return false;
                  final progress = progressMap[w.id];
                  if (_filter == WordFilter.known && !(progress?.isKnown ?? false)) return false;
                  if (_filter == WordFilter.unknown && (progress?.isKnown ?? false)) return false;
                  return true;
                }).toList();

                if (filtered.isEmpty) {
                  return const Center(child: Text('단어가 없습니다', style: TextStyle(color: AppTheme.textSecondary)));
                }

                return ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: filtered.length,
                  itemBuilder: (context, i) {
                    final word = filtered[i];
                    return WordListItem(
                      word: word,
                      progress: progressMap[word.id],
                    );
                  },
                );
              },
            ),
          ),
          const BannerAdWidget(),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _FilterChip({required this.label, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        decoration: BoxDecoration(
          color: selected ? AppTheme.primary : AppTheme.surface,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(label, style: TextStyle(color: selected ? Colors.white : AppTheme.textSecondary, fontSize: 12)),
      ),
    );
  }
}
