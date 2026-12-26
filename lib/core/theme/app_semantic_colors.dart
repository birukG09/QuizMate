import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

/// Colors that Material's [ColorScheme] does not provide: success states such
/// as correct answers, and the marker behind highlighted notes. Use
/// `colorScheme.error` for wrong answers.
///
/// Read it with `AppSemanticColors.of(context)`.
@immutable
class AppSemanticColors extends ThemeExtension<AppSemanticColors> {
  const AppSemanticColors({
    required this.success,
    required this.onSuccess,
    required this.successContainer,
    required this.onSuccessContainer,
    required this.highlight,
  });

  static const AppSemanticColors light = AppSemanticColors(
    success: AppColors.secondary30,
    onSuccess: Color(0xFFFFFFFF),
    successContainer: AppColors.primary95,
    onSuccessContainer: AppColors.ink,
    highlight: Color(0xFFC9EFD8),
  );

  static const AppSemanticColors dark = AppSemanticColors(
    success: AppColors.secondary80,
    onSuccess: AppColors.secondary10,
    successContainer: AppColors.secondary20,
    onSuccessContainer: AppColors.inkInverse,
    highlight: Color(0xFF1F5236),
  );

  final Color success;
  final Color onSuccess;
  final Color successContainer;
  final Color onSuccessContainer;

  /// Background of highlighted text. Pair with `colorScheme.onSurface`.
  final Color highlight;

  static AppSemanticColors of(BuildContext context) =>
      Theme.of(context).extension<AppSemanticColors>()!;

  @override
  AppSemanticColors copyWith({
    Color? success,
    Color? onSuccess,
    Color? successContainer,
    Color? onSuccessContainer,
    Color? highlight,
  }) {
    return AppSemanticColors(
      success: success ?? this.success,
      onSuccess: onSuccess ?? this.onSuccess,
      successContainer: successContainer ?? this.successContainer,
      onSuccessContainer: onSuccessContainer ?? this.onSuccessContainer,
      highlight: highlight ?? this.highlight,
    );
  }

  @override
  AppSemanticColors lerp(AppSemanticColors? other, double t) {
    if (other == null) return this;
    return AppSemanticColors(
      success: Color.lerp(success, other.success, t)!,
      onSuccess: Color.lerp(onSuccess, other.onSuccess, t)!,
      successContainer: Color.lerp(
        successContainer,
        other.successContainer,
        t,
      )!,
      onSuccessContainer: Color.lerp(
        onSuccessContainer,
        other.onSuccessContainer,
        t,
      )!,
      highlight: Color.lerp(highlight, other.highlight, t)!,
    );
  }
}
