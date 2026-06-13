import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vocab_app/domain/entities/word.dart';
import 'package:vocab_app/presentation/widgets/flash_card.dart';

void main() {
  const word = Word(id: '1', english: 'apple', korean: '사과', category: '음식');

  testWidgets('앞면에 영어 단어 표시', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: FlashCard(word: word, onKnown: null, onUnknown: null),
        ),
      ),
    );
    expect(find.text('apple'), findsOneWidget);
    expect(find.text('사과'), findsNothing);
  });

  testWidgets('탭하면 한국어 뜻 표시', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: FlashCard(word: word, onKnown: null, onUnknown: null),
        ),
      ),
    );
    await tester.tap(find.byType(GestureDetector).first);
    await tester.pumpAndSettle();
    expect(find.text('사과'), findsOneWidget);
  });

  testWidgets('뒤집힌 후 알아요 버튼 표시', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: FlashCard(word: word, onKnown: () {}, onUnknown: () {}),
        ),
      ),
    );
    await tester.tap(find.byType(GestureDetector).first);
    await tester.pumpAndSettle();
    expect(find.text('알아요'), findsOneWidget);
    expect(find.text('몰라요'), findsOneWidget);
  });
}
