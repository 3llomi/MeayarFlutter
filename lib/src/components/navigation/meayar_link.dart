import 'package:material_ui/material_ui.dart';
import '../../core/icons/meayar_icons.dart';
import '../../core/theme/meayar_colors.dart';
import '../../core/theme/meayar_theme.dart';
import '../../core/widgets/meayar_focus_ring.dart';
import '../../core/widgets/meayar_tap_target.dart';

/// Text size of a [MeayarLink]: 14, 16 or 18.
enum MeayarLinkSize { sm, md, lg }

/// Official MEAYAR underlined navigation link.
///
/// The app performs the navigation in [onPressed]; a null [onPressed] disables
/// the link.
class MeayarLink extends StatefulWidget {
  const MeayarLink({
    super.key,
    required this.label,
    required this.onPressed,
    this.size = MeayarLinkSize.md,
    this.external = false,
    this.icon,
  });

  final String label;
  final VoidCallback? onPressed;
  final MeayarLinkSize size;

  /// Shows the external-link icon after the label. Opening outside the app is
  /// up to [onPressed].
  final bool external;

  /// Icon before the label.
  final IconData? icon;

  @override
  State<MeayarLink> createState() => _MeayarLinkState();
}

class _MeayarLinkState extends State<MeayarLink> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final meayar = context.meayar;
    final colors = meayar.colors;
    final typography = meayar.typography;
    final enabled = widget.onPressed != null;
    final hovered = enabled && _hovered;

    // Dark keeps the default colour on hover: the hover token is darker than
    // the dark page.
    final color = !enabled
        ? colors.textDisabled
        : hovered && !colors.isDark
            ? MeayarPrimitives.syrianGreen500
            : colors.textBrand;
    final style = switch (widget.size) {
      MeayarLinkSize.sm => typography.textSmMedium,
      MeayarLinkSize.md => typography.textMdMedium,
      MeayarLinkSize.lg => typography.textLgMedium,
    };
    final iconSize = widget.size == MeayarLinkSize.sm ? 16.0 : 20.0;
    const radius = BorderRadius.all(Radius.circular(2.0));

    return MeayarHitSlop(
      child: MeayarTapTarget(
        child: MergeSemantics(
          child: Semantics(
            link: true,
            enabled: enabled,
            child: MeayarFocusRing(
              borderRadius: radius,
              child: Material(
                type: MaterialType.transparency,
                child: InkWell(
                  onTap: widget.onPressed,
                  onHover: (value) => setState(() => _hovered = value),
                  borderRadius: radius,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    spacing: 4.0,
                    children: [
                      if (widget.icon != null) Icon(widget.icon, size: iconSize, color: color),
                      Flexible(
                        child: Text(
                          widget.label,
                          style: style.copyWith(
                            color: color,
                            decoration: enabled ? TextDecoration.underline : TextDecoration.none,
                            decorationColor: color,
                            decorationThickness: hovered ? 2.0 : 1.0,
                          ),
                        ),
                      ),
                      if (widget.external)
                        Transform.flip(
                          flipX: Directionality.of(context) == TextDirection.rtl,
                          child: Icon(MeayarIcons.externalLink, size: iconSize, color: color),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
