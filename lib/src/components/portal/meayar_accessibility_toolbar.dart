import 'package:material_ui/material_ui.dart';
import '../../core/icons/meayar_icons.dart';
import '../../core/localization/meayar_localizations.dart';
import '../../core/theme/meayar_theme.dart';
import '../../core/widgets/meayar_tap_target.dart';
import '../../core/widgets/meayar_focus_ring.dart';

/// Official MEAYAR Accessibility Toolbar.
/// Critical for Syrian e-government portals to support elder citizens and users with visual needs.
class MeayarAccessibilityToolbar extends StatelessWidget {
  const MeayarAccessibilityToolbar({
    super.key,
    required this.onFontScaleDecrease,
    required this.onFontScaleReset,
    required this.onFontScaleIncrease,
    required this.isHighContrast,
    required this.onToggleHighContrast,
    this.label,
    this.decreaseTooltip,
    this.resetTooltip,
    this.increaseTooltip,
    this.highContrastLabel,
  });

  final VoidCallback onFontScaleDecrease;
  final VoidCallback onFontScaleReset;
  final VoidCallback onFontScaleIncrease;
  final bool isHighContrast;
  final ValueChanged<bool> onToggleHighContrast;

  /// Texts left null come from [MeayarLocalizations].
  final String? label;
  final String? decreaseTooltip;
  final String? resetTooltip;
  final String? increaseTooltip;
  final String? highContrastLabel;

  @override
  Widget build(BuildContext context) {
    final meayar = context.meayar;
    final colors = meayar.colors;
    final typography = meayar.typography;
    final loc = MeayarLocalizations.of(context);

    return MeayarHitHost(child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 6.0),
      decoration: BoxDecoration(
        color: colors.backgroundSubtle,
        borderRadius: meayar.shapes.medium,
        border: Border.all(color: colors.borderSubtle, width: 1.0),
      ),
      // Wraps to more rows instead of shrinking the targets and the text.
      child: Wrap(
        spacing: 8.0,
        runSpacing: 8.0,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(MeayarIcons.user, size: 16.0, color: colors.iconSecondary),
              const SizedBox(width: 6.0),
              Flexible(
                child: Text(
                  label ?? loc.a11yToolbarLabel,
                  style: typography.textXsMedium.copyWith(color: colors.textSecondary),
                ),
              ),
            ],
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            spacing: 4.0,
            children: [
              // Font Size Controls
              _ToolbarButton(
                label: 'A-',
                tooltip: decreaseTooltip ?? loc.a11yDecreaseFont,
                onTap: onFontScaleDecrease,
                textStyle: typography.textXsMedium.copyWith(color: colors.textPrimary),
              ),
              _ToolbarButton(
                label: 'A',
                tooltip: resetTooltip ?? loc.a11yDefaultFont,
                onTap: onFontScaleReset,
                textStyle: typography.textSmBold.copyWith(color: colors.textPrimary),
              ),
              _ToolbarButton(
                label: 'A+',
                tooltip: increaseTooltip ?? loc.a11yIncreaseFont,
                onTap: onFontScaleIncrease,
                textStyle: typography.textMdBold.copyWith(color: colors.textPrimary),
              ),
            ],
          ),
          // High Contrast Toggle (Prominent Left Button)
          MeayarHitSlop(child: Semantics(button: true, toggled: isHighContrast, child: MeayarFocusRing(child: Material(
            color: isHighContrast ? colors.backgroundBrand : colors.backgroundSurface,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(6.0),
              side: BorderSide(
                color: isHighContrast ? colors.borderBrand : colors.borderSubtle,
                width: 1.0,
              ),
            ),
            child: InkWell(
              onTap: () => onToggleHighContrast(!isHighContrast),
              borderRadius: BorderRadius.circular(6.0),
              child: Container(
                constraints: const BoxConstraints(minHeight: 40.0),
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Center(
                  widthFactor: 1.0,
                  heightFactor: 1.0,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        isHighContrast ? Icons.contrast_rounded : Icons.contrast_outlined,
                        size: 16.0,
                        color: isHighContrast ? colors.textInverse : colors.iconSecondary,
                      ),
                      const SizedBox(width: 4.0),
                      Flexible(
                        child: Text(
                          highContrastLabel ?? loc.a11yHighContrast,
                          style: typography.textXsMedium.copyWith(
                            color: isHighContrast ? colors.textInverse : colors.textPrimary,
                            fontWeight: isHighContrast ? FontWeight.w600 : FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          )))),
        ],
      ),
    ));
  }
}

class _ToolbarButton extends StatelessWidget {
  const _ToolbarButton({
    required this.label,
    required this.tooltip,
    required this.onTap,
    this.textStyle,
  });

  final String label;
  final String tooltip;
  final VoidCallback onTap;
  final TextStyle? textStyle;

  @override
  Widget build(BuildContext context) {
    final meayar = context.meayar;
    final colors = meayar.colors;
    final typography = meayar.typography;

    return Tooltip(
      message: tooltip,
      child: MeayarHitSlop(maxStart: 2.0, maxEnd: 2.0, child: MeayarFocusRing(child: Material(
        color: colors.backgroundSurface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(6.0),
          side: BorderSide(color: colors.borderSubtle, width: 1.0),
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(6.0),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minWidth: 40.0, minHeight: 40.0),
            child: Center(
              widthFactor: 1.0,
              heightFactor: 1.0,
              child: Text(
                label,
                textDirection: TextDirection.ltr,
                style: textStyle ?? typography.textSmMedium.copyWith(color: colors.textPrimary),
              ),
            ),
          ),
        ),
      ))),
    );
  }
}
