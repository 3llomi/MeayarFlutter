import 'package:material_ui/material_ui.dart';
import '../../core/icons/meayar_icons.dart';
import '../../core/localization/meayar_localizations.dart';
import '../../core/theme/meayar_theme.dart';
import '../../core/widgets/meayar_tap_target.dart';
import '../buttons/meayar_button.dart';
import '../../core/widgets/meayar_focus_ring.dart';

/// Official MEAYAR Mobile Top App Bar.
/// Implements [PreferredSizeWidget] for direct use as `appBar` in [Scaffold].
/// Direction-aware back button automatic mirroring for Arabic RTL and English LTR.
class MeayarTopAppBar extends StatelessWidget implements PreferredSizeWidget {
  const MeayarTopAppBar({
    super.key,
    required this.title,
    this.subtitle,
    this.leading,
    VoidCallback? onNavigationPressed,
    @Deprecated('Use onNavigationPressed instead.')
    VoidCallback? onNavigationClick,
    this.actions,
    this.elevation = 0.0,
    this.bottom,
    this.centerTitle = false,
    this.backgroundColor,
    this.useSafeArea = true,
    this.showBottomBorder = true,
    this.backTooltip,
  }) : onNavigationPressed = onNavigationPressed ?? onNavigationClick;

  final String title;
  final String? subtitle;
  final Widget? leading;
  final VoidCallback? onNavigationPressed;

  /// Old name of [onNavigationPressed].
  @Deprecated('Use onNavigationPressed instead.')
  VoidCallback? get onNavigationClick => onNavigationPressed;
  final List<Widget>? actions;
  final double elevation;
  final PreferredSizeWidget? bottom;
  final bool centerTitle;
  final Color? backgroundColor;
  final bool useSafeArea;
  final bool showBottomBorder;

  /// Defaults to [MeayarLocalizations.backTooltip].
  final String? backTooltip;

  @override
  Size get preferredSize => Size.fromHeight(
        56.0 + (bottom?.preferredSize.height ?? 0.0),
      );

  @override
  Widget build(BuildContext context) {
    final meayar = context.meayar;
    final colors = meayar.colors;
    final typography = meayar.typography;
    final canPop = Navigator.canPop(context);

    Widget? effectiveLeading = leading;
    if (effectiveLeading == null && (canPop || onNavigationPressed != null)) {
      effectiveLeading = MeayarHitSlop(maxStart: 0.0, child: MeayarTapTarget(child: MeayarFocusRing(borderRadius: BorderRadius.circular(24.0), child: IconButton(
        icon: Icon(
          MeayarIcons.arrowBack, // mirrors itself in RTL
          color: colors.iconPrimary,
        ),
        tooltip: backTooltip ?? MeayarLocalizations.of(context).backTooltip,
        onPressed: onNavigationPressed ?? () => Navigator.maybePop(context),
      ))));
    }

    final content = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          // The 1 px border is part of the 56 px preferred height.
          height: showBottomBorder ? 55.0 : 56.0,
          child: MeayarHitHost(child: Row(
            children: [
              ?effectiveLeading,
              const SizedBox(width: 4.0),
              Expanded(
                // Capped like Material's AppBar: the bar has a fixed height.
                // With a subtitle the two lines only fit up to 1.3.
                child: MediaQuery.withClampedTextScaling(
                  maxScaleFactor: subtitle == null ? 1.34 : 1.3,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: centerTitle ? CrossAxisAlignment.center : CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: typography.textMdBold.copyWith(color: colors.textPrimary),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (subtitle != null) ...[
                        const SizedBox(height: 2.0),
                        Text(
                          subtitle!,
                          style: typography.text2xs.copyWith(color: colors.textSecondary),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              if (actions != null) ...actions!,
              const SizedBox(width: 4.0),
            ],
          )),
        ),
        ?bottom,
      ],
    );

    return Material(
      color: backgroundColor ?? colors.backgroundSurface,
      elevation: elevation,
      child: Container(
        decoration: BoxDecoration(
          border: showBottomBorder
              ? Border(bottom: BorderSide(color: colors.borderSubtle, width: 1.0))
              : null,
        ),
        child: useSafeArea
            ? SafeArea(
                bottom: false,
                child: content,
              )
            : content,
      ),
    );
  }
}

/// Convenience icon-only button for app bar actions.
class MeayarIconButton extends StatelessWidget {
  const MeayarIconButton({
    super.key,
    required this.onPressed,
    required this.icon,
    this.size = MeayarButtonSize.md,
    this.variant = MeayarButtonVariant.ghost,
    this.enabled = true,
    this.semanticLabel,
  });

  final VoidCallback onPressed;
  final Widget icon;
  final MeayarButtonSize size;
  final MeayarButtonVariant variant;
  final bool enabled;

  /// Screen reader name for the icon.
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final meayar = context.meayar;
    final specs = MeayarButtonSpecs.get(size);
    final fg = variant == MeayarButtonVariant.ghost ? meayar.colors.iconSecondary : null;

    return MeayarButton(
      onPressed: enabled ? onPressed : null,
      size: size,
      variant: variant,
      foregroundColor: fg,
      padding: EdgeInsets.zero,
      child: Semantics(
        label: semanticLabel,
        child: SizedBox(width: specs.height, child: Center(child: icon)),
      ),
    );
  }
}
