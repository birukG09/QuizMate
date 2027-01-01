import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_dimensions.dart';
import 'design_icon.dart';

enum HomeTab {
  home('Home', DesignGlyph.home),
  library('Library', DesignGlyph.book),
  scan('Scan', DesignGlyph.plus),
  study('Study', DesignGlyph.brain),
  profile('Profile', DesignGlyph.user);

  const HomeTab(this.label, this.icon);

  final String label;
  final DesignGlyph icon;
}

/// Bottom navigation with a raised Scan button.
class HomeBottomNav extends StatelessWidget {
  const HomeBottomNav({super.key, required this.onSelected});

  final ValueChanged<HomeTab> onSelected;

  /// How far the Scan button rises above the bar.
  static const double _raise = 13;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Stack(
      children: [
        Positioned.fill(
          top: _raise,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: colors.surface,
              border: Border(top: BorderSide(color: colors.outlineVariant)),
            ),
          ),
        ),
        SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(9, 0, 9, 18),
            // Five labels have to share the width, so limit how much they grow.
            child: MediaQuery.withClampedTextScaling(
              maxScaleFactor: 1.3,
              child: Center(
                heightFactor: 1,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: AppSizes.maxContentWidth,
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      for (final tab in HomeTab.values)
                        Expanded(
                          child: _NavItem(
                            tab: tab,
                            onTap: () => onSelected(tab),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({required this.tab, required this.onTap});

  final HomeTab tab;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isSelected = tab == HomeTab.home;
    final color = isSelected ? colors.secondary : colors.outline;

    final icon = tab == HomeTab.scan
        ? Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: colors.primary,
              border: Border.all(color: colors.surface, width: 4),
            ),
            alignment: Alignment.center,
            child: DesignIcon(tab.icon, color: colors.onPrimary, size: 24),
          )
        : DesignIcon(tab.icon, color: color);

    return Semantics(
      button: true,
      selected: isSelected,
      child: InkResponse(
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: AppSizes.minTapTarget),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.end,
            spacing: 3,
            children: [
              icon,
              Text(
                tab.label,
                style: theme.textTheme.labelSmall?.copyWith(
                  color: color,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
