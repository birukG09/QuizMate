import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'core/theme/app_theme.dart';
import 'core/theme/app_typography.dart';
import 'core/theme/theme_controller.dart';
import 'features/home/screens/home_screen.dart';

void main() {
  LicenseRegistry.addLicense(() async* {
    final license = await rootBundle.loadString('assets/fonts/OFL.txt');
    yield LicenseEntryWithLineBreaks([AppTypography.fontFamily], license);
  });

  runApp(const QuizMateApp());
}

class QuizMateApp extends StatefulWidget {
  const QuizMateApp({super.key});

  @override
  State<QuizMateApp> createState() => _QuizMateAppState();
}

class _QuizMateAppState extends State<QuizMateApp> {
  final _themeController = ThemeController(ThemeMode.light);

  @override
  void dispose() {
    _themeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ThemeScope(
      controller: _themeController,
      child: Builder(
        builder: (context) => MaterialApp(
          title: 'QuizMate',
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: ThemeScope.of(context).value,
          home: const HomeScreen(),
        ),
      ),
    );
  }
}
