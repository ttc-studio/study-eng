import 'dart:convert';
import 'package:flutter/services.dart';
import '../../domain/entities/word.dart';

class WordRepository {
  List<Word>? _cache;

  Future<List<Word>> getAll() async {
    if (_cache != null) return _cache!;
    final jsonString = await rootBundle.loadString('assets/words.json');
    final jsonList = json.decode(jsonString) as List<dynamic>;
    _cache = jsonList
        .map((e) => Word.fromJson(e as Map<String, dynamic>))
        .toList();
    return _cache!;
  }

  Future<List<String>> getCategories() async {
    final words = await getAll();
    return words.map((w) => w.category).toSet().toList()..sort();
  }
}
