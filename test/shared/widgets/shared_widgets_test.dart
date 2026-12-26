import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quizmate/core/theme/app_theme.dart';
import 'package:quizmate/shared/widgets/app_button.dart';
import 'package:quizmate/shared/widgets/app_card.dart';
import 'package:quizmate/shared/widgets/app_text_field.dart';

Widget _wrap(Widget child) {
  return MaterialApp(
    theme: AppTheme.light,
    home: Scaffold(body: Center(child: child)),
  );
}

void main() {
  group('AppButton', () {
    for (final variant in AppButtonVariant.values) {
      testWidgets('${variant.name} calls onPressed', (tester) async {
        var taps = 0;
        await tester.pumpWidget(
          _wrap(
            AppButton(label: 'Go', variant: variant, onPressed: () => taps++),
          ),
        );

        await tester.tap(find.text('Go'));

        expect(taps, 1);
      });
    }

    testWidgets('shows a spinner and ignores taps while loading', (
      tester,
    ) async {
      var taps = 0;
      await tester.pumpWidget(
        _wrap(AppButton(label: 'Go', isLoading: true, onPressed: () => taps++)),
      );

      await tester.tap(find.text('Go'));

      expect(taps, 0);
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });
  });

  testWidgets('AppCard calls onTap', (tester) async {
    var taps = 0;
    await tester.pumpWidget(
      _wrap(AppCard(onTap: () => taps++, child: const Text('Biology'))),
    );

    await tester.tap(find.text('Biology'));

    expect(taps, 1);
  });

  group('AppTextField', () {
    testWidgets('reveals and hides obscured text', (tester) async {
      await tester.pumpWidget(
        _wrap(const AppTextField(label: 'Password', obscureText: true)),
      );
      bool isObscured() =>
          tester.widget<EditableText>(find.byType(EditableText)).obscureText;

      expect(isObscured(), isTrue);

      await tester.tap(find.byType(IconButton));
      await tester.pump();
      expect(isObscured(), isFalse);

      await tester.tap(find.byType(IconButton));
      await tester.pump();
      expect(isObscured(), isTrue);
    });

    testWidgets('shows the validator message', (tester) async {
      final formKey = GlobalKey<FormState>();
      await tester.pumpWidget(
        _wrap(
          Form(
            key: formKey,
            child: AppTextField(
              label: 'Email',
              validator: (value) =>
                  (value ?? '').isEmpty ? 'Enter your email' : null,
            ),
          ),
        ),
      );

      expect(formKey.currentState!.validate(), isFalse);
      await tester.pump();

      expect(find.text('Enter your email'), findsOneWidget);
    });
  });
}
