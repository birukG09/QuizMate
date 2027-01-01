import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quizmate/core/theme/app_theme.dart';
import 'package:quizmate/features/flashcards/screens/flashcards_screen.dart';
import 'package:quizmate/features/quizzes/screens/quizzes_screen.dart';

void main() {
  testWidgets('flips cards and preserves position when navigating back', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(theme: AppTheme.light, home: const FlashcardsScreen()),
    );
    await tester.tap(find.text('Cell biology'));
    await tester.pumpAndSettle();
    expect(find.text('Card 1 of 3'), findsOneWidget);
    await tester.tap(find.text('Tap to flip'));
    await tester.pumpAndSettle();
    expect(
      find.text('The mitochondrion produces most of the cell’s ATP.'),
      findsOneWidget,
    );
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('Card 2 of 3'), findsOneWidget);
    expect(find.text('Question'), findsOneWidget);
    await tester.tap(find.text('Previous'));
    await tester.pumpAndSettle();
    expect(find.text('Card 1 of 3'), findsOneWidget);
  });

  testWidgets('answers can be revised and results can be retried', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(theme: AppTheme.dark, home: const QuizzesScreen()),
    );
    await tester.tap(find.text('Cell biology basics'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Nucleus'));
    await tester.tap(find.text('Mitochondrion'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cell membrane'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Nucleus'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('See results'));
    await tester.pumpAndSettle();
    expect(find.text('3 / 3 correct'), findsOneWidget);
    await tester.tap(find.text('Try again'));
    await tester.pumpAndSettle();
    expect(find.text('Question 1 of 3'), findsOneWidget);
  });
}
