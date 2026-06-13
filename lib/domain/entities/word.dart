class Word {
  final String id;
  final String english;
  final String korean;
  final String category;

  const Word({
    required this.id,
    required this.english,
    required this.korean,
    required this.category,
  });

  factory Word.fromJson(Map<String, dynamic> json) => Word(
        id: json['id'] as String,
        english: json['english'] as String,
        korean: json['korean'] as String,
        category: json['category'] as String,
      );
}
