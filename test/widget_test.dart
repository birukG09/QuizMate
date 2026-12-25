import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quizmate/core/theme/theme_preview_screen.dart';
import 'package:quizmate/main.dart';

void main() {
  testWidgets('switches between light and dark themes', (tester) async {
    await tester.pumpWidget(const QuizMateApp());
    Brightness brightness() =>
        Theme.of(tester.element(find.byType(ThemePreviewScreen))).brightness;

    // The preview has a looping spinner, so pumpAndSettle would never finish.
    await tester.tap(find.text('Dark'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(brightness(), Brightness.dark);

    await tester.tap(find.text('Light'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(brightness(), Brightness.light);
  });
}
