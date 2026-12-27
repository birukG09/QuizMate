import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quizmate/core/theme/theme_controller.dart';
import 'package:quizmate/features/home/screens/home_screen.dart';
import 'package:quizmate/main.dart';

void main() {
  testWidgets('opens each main feature from the home screen', (tester) async {
    await tester.pumpWidget(const QuizMateApp());

    Future<void> tapAndExpect(List<String> taps, String name) async {
      for (final label in taps) {
        await tester.tap(find.text(label));
        await tester.pumpAndSettle();
      }
      expect(find.text('$name is coming soon.'), findsOneWidget);

      await tester.tap(find.byType(BackButton));
      await tester.pumpAndSettle();
    }

    await tapAndExpect(['Library'], 'Subjects');
    for (final entry in [
      ('Flashcards', 'Cell biology'),
      ('Quizzes', 'Cell biology basics'),
    ]) {
      await tester.tap(find.text('Study'));
      await tester.pumpAndSettle();
      await tester.tap(find.text(entry.$1));
      await tester.pumpAndSettle();
      expect(find.text(entry.$2), findsOneWidget);
      await tester.tap(find.byType(BackButton));
      await tester.pumpAndSettle();
    }
  });

  testWidgets('switches between light and dark themes', (tester) async {
    await tester.pumpWidget(const QuizMateApp());
    BuildContext context() => tester.element(find.byType(HomeScreen));

    for (final mode in [ThemeMode.dark, ThemeMode.light]) {
      ThemeScope.of(context()).value = mode;
      await tester.pumpAndSettle();
      expect(Theme.of(context()).brightness.name, mode.name);
    }
  });

  testWidgets('fits a small screen with large text', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearAllTestValues);

    await tester.pumpWidget(const QuizMateApp());

    expect(tester.takeException(), isNull);
  });
}
