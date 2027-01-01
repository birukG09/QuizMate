/// Spacing scale, based on a 4px grid. Use for padding, margins and gaps.
abstract final class AppSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;

  /// Padding between the screen edge and its content.
  static const double xl = 20;

  static const double xxl = 24;
  static const double xxxl = 32;
}

/// Corner radii.
abstract final class AppRadius {
  /// Icon tiles and other small elements.
  static const double sm = 10;

  /// Inputs and notices.
  static const double md = 12;

  static const double button = 14;

  /// Cards.
  static const double lg = 16;

  /// Large illustration panels.
  static const double xl = 24;

  /// Fully rounded ends, for example tags and progress bars.
  static const double full = 999;
}

/// Fixed component sizes.
abstract final class AppSizes {
  /// Minimum height of anything tappable.
  static const double minTapTarget = 48;

  static const double iconSm = 18;
  static const double iconMd = 24;

  static const double borderWidth = 1;
  static const double focusedBorderWidth = 2;

  static const double progressBarHeight = 8;

  /// Widest a single column of content should grow on tablet, web and desktop.
  static const double maxContentWidth = 640;
}
