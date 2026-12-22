import 'package:material_ui/material_ui.dart';
import '../../core/icons/meayar_icons.dart';
import '../../core/theme/meayar_colors.dart';
import '../../core/theme/meayar_theme.dart';
import '../../core/utils/content_direction.dart';
import '../../core/widgets/meayar_tap_target.dart';
import '../../core/widgets/meayar_focus_ring.dart';
import '../../core/localization/meayar_localizations.dart';

enum MeayarSnackbarStyle {
  inverse,
  brand,
  success,
  error,
  warning,
  info,
}

/// Official MEAYAR Floating SnackBar / Toast notification.
class MeayarSnackbar {
  const MeayarSnackbar._();

  static void show(
    BuildContext context, {
    required String message,
    MeayarSnackbarStyle? variant,
    @Deprecated('Use variant instead.') MeayarSnackbarStyle? style,
    String? actionLabel,
    VoidCallback? onAction,
    Duration duration = const Duration(seconds: 4),
    Widget? icon,
  }) {
    final meayar = context.meayar;
    final colors = meayar.colors;
    final typography = meayar.typography;
    final resolved = _MeayarSnackbarResolvedStyle.resolve(
      variant ?? style ?? MeayarSnackbarStyle.inverse,
      colors,
    );
    final bg = resolved.bg;
    final fg = resolved.fg;
    final actionColor = resolved.actionColor;

    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        backgroundColor: bg,
        duration: duration,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: meayar.shapes.medium, side: resolved.side),
        content: Row(
          children: [
            if (icon != null) ...[
              icon,
              const SizedBox(width: 12.0),
            ] else if (resolved.defaultIcon != null) ...[
              Icon(
                resolved.defaultIcon,
                size: 20.0,
                color: fg,
              ),
              const SizedBox(width: 12.0),
            ],
            Expanded(
              child: Text(
                isolateLtr(message),
                style: typography.textSmMedium.copyWith(color: fg),
              ),
            ),
          ],
        ),
        action: actionLabel != null
            ? SnackBarAction(
                label: actionLabel,
                textColor: actionColor,
                onPressed: onAction ?? () {},
              )
            : null,
      ),
    );
  }
}

/// Standalone MEAYAR Snackbar widget for inline previews and custom snackbar hosts.
class MeayarSnackbarWidget extends StatelessWidget {
  const MeayarSnackbarWidget({
    super.key,
    required this.message,
    this.actionLabel,
    VoidCallback? onAction,
    @Deprecated('Use onAction instead.') VoidCallback? onActionClick,
    VoidCallback? onClose,
    @Deprecated('Use onClose instead.') VoidCallback? onDismissClick,
    MeayarSnackbarStyle? variant,
    @Deprecated('Use variant instead.') MeayarSnackbarStyle? style,
    this.icon,
  })  : onAction = onAction ?? onActionClick,
        onClose = onClose ?? onDismissClick,
        variant = variant ?? style ?? MeayarSnackbarStyle.inverse;

  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;
  final VoidCallback? onClose;
  final MeayarSnackbarStyle variant;
  final Widget? icon;

  /// Old name of [onAction].
  @Deprecated('Use onAction instead.')
  VoidCallback? get onActionClick => onAction;

  /// Old name of [onClose].
  @Deprecated('Use onClose instead.')
  VoidCallback? get onDismissClick => onClose;

  /// Old name of [variant].
  @Deprecated('Use variant instead.')
  MeayarSnackbarStyle get style => variant;

  @override
  Widget build(BuildContext context) {
    final meayar = context.meayar;
    final colors = meayar.colors;
    final typography = meayar.typography;
    final resolved = _MeayarSnackbarResolvedStyle.resolve(variant, colors);
    final bg = resolved.bg;
    final fg = resolved.fg;
    final actionColor = resolved.actionColor;

    return Material(
      color: bg,
      shape: RoundedRectangleBorder(borderRadius: meayar.shapes.medium, side: resolved.side),
      elevation: 4.0,
      clipBehavior: Clip.antiAlias,
      child: MeayarHitHost(
        child: ConstrainedBox(
        // A 48px target needs a 48px card (44 without it).
        constraints: BoxConstraints(minHeight: actionLabel != null || onDismissClick != null ? 48.0 : 0.0),
        child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
        child: Row(
          children: [
            if (icon != null) ...[
              icon!,
              const SizedBox(width: 12.0),
            ] else if (resolved.defaultIcon != null) ...[
              Icon(
                resolved.defaultIcon,
                size: 20.0,
                color: fg,
              ),
              const SizedBox(width: 12.0),
            ],
            // The action stays beside the message; it drops below only when both
            // do not fit on one line.
            Expanded(
              child: OverflowBar(
                alignment: MainAxisAlignment.spaceBetween,
                spacing: 12.0,
                overflowSpacing: 4.0,
                children: [
                  Text(
                    isolateLtr(message),
                    style: typography.textSmMedium.copyWith(color: fg),
                  ),
                  if (actionLabel != null)
                    // Grows towards the message, never over the dismiss button.
                    MeayarHitSlop(
                      maxStart: 48.0,
                      maxEnd: onDismissClick != null ? 0.0 : 16.0,
                      child: Semantics(
                        button: true,
                        child: MeayarFocusRing(
                          child: InkWell(
                            onTap: onActionClick,
                            child: Text(
                              actionLabel!,
                              style: typography.textSmBold.copyWith(color: actionColor),
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            if (onDismissClick != null) ...[
              const SizedBox(width: 8.0),
              MeayarHitSlop(
                maxStart: actionLabel != null ? 8.0 : 48.0,
                maxEnd: 16.0,
                child: Semantics(
                  button: true,
                  label: MeayarLocalizations.of(context).closeLabel,
                  child: MeayarFocusRing(
                    child: InkWell(
                      onTap: onClose,
                      child: Icon(MeayarIcons.close, size: 18.0, color: fg),
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
      ),
      ),
    );
  }
}

class _MeayarSnackbarResolvedStyle {
  const _MeayarSnackbarResolvedStyle({
    required this.bg,
    required this.fg,
    required this.actionColor,
    this.defaultIcon,
    this.side = BorderSide.none,
  });

  final BorderSide side;
  final Color bg;
  final Color fg;
  final Color actionColor;
  final IconData? defaultIcon;

  static _MeayarSnackbarResolvedStyle resolve(
    MeayarSnackbarStyle style,
    MeayarColors colors,
  ) {
    // Both dark-filled styles need an outline to stand off a dark page.
    final outline = colors.isDark ? BorderSide(color: colors.borderStrong) : BorderSide.none;
    switch (style) {
      case MeayarSnackbarStyle.inverse:
        return _MeayarSnackbarResolvedStyle(
          bg: MeayarPrimitives.neutral900,
          fg: Colors.white,
          actionColor: MeayarPrimitives.syrianGold400,
          side: outline,
        );
      case MeayarSnackbarStyle.brand:
        return _MeayarSnackbarResolvedStyle(
          bg: MeayarPrimitives.syrianGreen400,
          fg: Colors.white,
          actionColor: MeayarPrimitives.syrianGold400,
          side: outline,
        );
      case MeayarSnackbarStyle.success:
        return _MeayarSnackbarResolvedStyle(
          bg: colors.backgroundSuccessSubtle,
          fg: colors.textSuccess,
          actionColor: colors.textSuccess,
          defaultIcon: MeayarIcons.checkCircle,
        );
      case MeayarSnackbarStyle.error:
        return _MeayarSnackbarResolvedStyle(
          bg: colors.backgroundErrorSubtle,
          fg: colors.textError,
          actionColor: colors.textError,
          defaultIcon: MeayarIcons.error,
        );
      case MeayarSnackbarStyle.warning:
        return _MeayarSnackbarResolvedStyle(
          bg: colors.backgroundWarningSubtle,
          fg: colors.textWarning,
          actionColor: colors.textWarning,
          defaultIcon: MeayarIcons.warning,
        );
      case MeayarSnackbarStyle.info:
        return _MeayarSnackbarResolvedStyle(
          bg: colors.backgroundInfoSubtle,
          fg: colors.textInfo,
          actionColor: colors.textInfo,
          defaultIcon: MeayarIcons.info,
        );
    }
  }
}
