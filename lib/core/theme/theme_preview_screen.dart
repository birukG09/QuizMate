import 'package:material_ui/material_ui.dart';

import '../../shared/widgets/app_button.dart';
import '../../shared/widgets/app_card.dart';
import '../../shared/widgets/app_text_field.dart';
import '../constants/app_dimensions.dart';
import 'app_semantic_colors.dart';
import 'theme_controller.dart';

/// Shows the design system in one place, for reference and for checking changes
/// in light and dark mode. Temporary home screen until the real one is built.
class ThemePreviewScreen extends StatelessWidget {
  const ThemePreviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('QuizMate design system')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: AppSizes.maxContentWidth,
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: AppSpacing.xxxl,
                children: [
                  _Section(title: 'Theme', child: _ThemeModePicker()),
                  _Section(title: 'Colors', child: _ColorSwatches()),
                  _Section(title: 'Typography', child: _TypeSamples()),
                  _Section(title: 'Buttons', child: _ButtonSamples()),
                  _Section(title: 'Cards', child: _CardSamples()),
                  _Section(title: 'Inputs', child: _InputSamples()),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.md,
      children: [
        Text(title, style: Theme.of(context).textTheme.titleMedium),
        child,
      ],
    );
  }
}

class _ThemeModePicker extends StatelessWidget {
  const _ThemeModePicker();

  @override
  Widget build(BuildContext context) {
    final controller = ThemeScope.of(context);

    return SegmentedButton<ThemeMode>(
      showSelectedIcon: false,
      segments: const [
        ButtonSegment(value: ThemeMode.system, label: Text('System')),
        ButtonSegment(value: ThemeMode.light, label: Text('Light')),
        ButtonSegment(value: ThemeMode.dark, label: Text('Dark')),
      ],
      selected: {controller.value},
      onSelectionChanged: (modes) => controller.value = modes.single,
    );
  }
}

class _ColorSwatches extends StatelessWidget {
  const _ColorSwatches();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final semantic = AppSemanticColors.of(context);

    return Wrap(
      spacing: AppSpacing.sm,
      runSpacing: AppSpacing.sm,
      children: [
        _Swatch('Primary', colors.primary, colors.onPrimary),
        _Swatch(
          'Primary container',
          colors.primaryContainer,
          colors.onPrimaryContainer,
        ),
        _Swatch('Secondary', colors.secondary, colors.onSecondary),
        _Swatch(
          'Secondary container',
          colors.secondaryContainer,
          colors.onSecondaryContainer,
        ),
        _Swatch('Success', semantic.success, semantic.onSuccess),
        _Swatch('Highlight', semantic.highlight, colors.onSurface),
        _Swatch('Error', colors.error, colors.onError),
      ],
    );
  }
}

class _Swatch extends StatelessWidget {
  const _Swatch(this.name, this.background, this.foreground);

  final String name;
  final Color background;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(AppRadius.sm),
      ),
      child: Text(
        name,
        style: Theme.of(context).textTheme.labelLarge
            ?.copyWith(color: foreground),
      ),
    );
  }
}

class _TypeSamples extends StatelessWidget {
  const _TypeSamples();

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.sm,
      children: [
        Text('Display', style: text.displaySmall),
        Text('Screen title', style: text.headlineLarge),
        Text('Quiz question', style: text.headlineSmall),
        Text('Section heading', style: text.titleMedium),
        Text('Answer text', style: text.bodyLarge),
        Text('General text', style: text.bodyMedium),
        Text('Caption', style: text.bodySmall),
      ],
    );
  }
}

class _ButtonSamples extends StatelessWidget {
  const _ButtonSamples();

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppSpacing.sm,
      runSpacing: AppSpacing.sm,
      children: [
        AppButton(
          label: 'Start quiz',
          icon: Icons.play_arrow,
          onPressed: () {},
        ),
        AppButton(
          label: 'Review answers',
          variant: AppButtonVariant.secondary,
          onPressed: () {},
        ),
        AppButton(
          label: 'Save for later',
          variant: AppButtonVariant.outlined,
          onPressed: () {},
        ),
        AppButton(
          label: 'Skip',
          variant: AppButtonVariant.text,
          onPressed: () {},
        ),
        AppButton(label: 'Submitting', isLoading: true, onPressed: () {}),
        const AppButton(label: 'Disabled', onPressed: null),
      ],
    );
  }
}

class _CardSamples extends StatelessWidget {
  const _CardSamples();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final semantic = AppSemanticColors.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.sm,
      children: [
        AppCard(
          onTap: () {},
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.md,
            children: [
              Text('Biology', style: theme.textTheme.titleLarge),
              Text(
                '6 of 10 questions answered',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
              const LinearProgressIndicator(value: 0.6),
            ],
          ),
        ),
        AppCard(
          isSelected: true,
          onTap: () {},
          child: Text(
            'Selected answer',
            style: theme.textTheme.titleSmall?.copyWith(
              color: colors.onPrimaryContainer,
            ),
          ),
        ),
        _AnswerCard(
          text: 'Correct answer',
          icon: Icons.check_circle,
          background: semantic.successContainer,
          foreground: semantic.onSuccessContainer,
          iconColor: semantic.success,
        ),
        _AnswerCard(
          text: 'Wrong answer',
          icon: Icons.cancel,
          background: colors.errorContainer,
          foreground: colors.onErrorContainer,
          iconColor: colors.error,
        ),
      ],
    );
  }
}

class _AnswerCard extends StatelessWidget {
  const _AnswerCard({
    required this.text,
    required this.icon,
    required this.background,
    required this.foreground,
    required this.iconColor,
  });

  final String text;
  final IconData icon;
  final Color background;
  final Color foreground;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      color: background,
      child: Row(
        spacing: AppSpacing.md,
        children: [
          Icon(icon, color: iconColor, size: AppSizes.iconMd),
          Expanded(
            child: Text(
              text,
              style: Theme.of(context).textTheme.titleSmall
                  ?.copyWith(color: foreground),
            ),
          ),
        ],
      ),
    );
  }
}

class _InputSamples extends StatelessWidget {
  const _InputSamples();

  @override
  Widget build(BuildContext context) {
    return const Column(
      spacing: AppSpacing.lg,
      children: [
        AppTextField(
          hint: 'Search decks, cards and notes',
          prefixIcon: Icons.search,
        ),
        AppTextField(
          label: 'Email',
          hint: 'name@example.com',
          prefixIcon: Icons.mail_outline,
          keyboardType: TextInputType.emailAddress,
        ),
        AppTextField(
          label: 'Password',
          prefixIcon: Icons.lock_outline,
          obscureText: true,
        ),
        AppTextField(label: 'Subject', errorText: 'Enter a subject'),
        AppTextField(
          label: 'School',
          hint: 'Set by your account',
          enabled: false,
        ),
      ],
    );
  }
}
