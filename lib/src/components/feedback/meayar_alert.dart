import 'dart:async';

import 'package:material_ui/material_ui.dart';
import '../../core/icons/meayar_icons.dart';
import '../../core/theme/meayar_theme.dart';
import '../../core/utils/content_direction.dart';
import '../../core/widgets/meayar_tap_target.dart';
import '../../core/widgets/meayar_focus_ring.dart';
import '../../core/localization/meayar_localizations.dart';
import '../../core/theme/meayar_theme_data.dart';

enum MeayarAlertStyle {
  primary,
  secondary,
  neutral,
  simple,
  success,
  warning,
  error,
}

/// Official MEAYAR Alert component supporting Syrian state styles.
class MeayarAlert extends StatelessWidget {
  const MeayarAlert({
    super.key,
    required this.title,
    required this.description,
    MeayarAlertStyle? variant,
    @Deprecated('Use variant instead.') MeayarAlertStyle? style,
    this.icon,
    VoidCallback? onClose,
    @Deprecated('Use onClose instead.') VoidCallback? onDismiss,
    this.action,
    this.borderRadius,
  })  : variant = variant ?? style ?? MeayarAlertStyle.secondary,
        onClose = onClose ?? onDismiss;

  final String title;
  final String description;
  final MeayarAlertStyle variant;
  final Widget? icon;
  final VoidCallback? onClose;
  final Widget? action;
  final BorderRadius? borderRadius;

  /// Old name of [variant].
  @Deprecated('Use variant instead.')
  MeayarAlertStyle get style => variant;

  /// Old name of [onClose].
  @Deprecated('Use onClose instead.')
  VoidCallback? get onDismiss => onClose;

  @override
  Widget build(BuildContext context) {
    final meayar = context.meayar;
    final colors = meayar.colors;
    final typography = meayar.typography;

    Color bg;
    Color fgTitle;
    Color fgDesc;
    Color iconColor;
    BorderSide? border;

    switch (variant) {
      case MeayarAlertStyle.primary:
        bg = colors.backgroundBrand;
        fgTitle = colors.textInverse;
        fgDesc = colors.isDark ? colors.textInverse : colors.textInverse.withValues(alpha: 0.85);
        iconColor = colors.textInverse;
        border = null;
        break;
      case MeayarAlertStyle.secondary:
        bg = colors.backgroundBrandSubtle;
        fgTitle = colors.textBrand;
        fgDesc = colors.textSecondary;
        iconColor = colors.iconBrand;
        border = BorderSide(color: colors.borderBrand.withValues(alpha: 0.3), width: 1.0);
        break;
      case MeayarAlertStyle.neutral:
        bg = colors.backgroundSubtle;
        fgTitle = colors.textPrimary;
        fgDesc = colors.textSecondary;
        iconColor = colors.iconSecondary;
        border = BorderSide(color: colors.borderSubtle, width: 1.0);
        break;
      case MeayarAlertStyle.simple:
        bg = Colors.transparent;
        fgTitle = colors.textPrimary;
        fgDesc = colors.textSecondary;
        iconColor = colors.iconBrand;
        border = BorderSide(color: colors.borderDefault, width: 1.0);
        break;
      case MeayarAlertStyle.success:
        bg = colors.backgroundSuccessSubtle;
        fgTitle = colors.textSuccess;
        fgDesc = colors.textSecondary;
        iconColor = colors.textSuccess;
        border = BorderSide(color: colors.textSuccess.withValues(alpha: 0.3), width: 1.0);
        break;
      case MeayarAlertStyle.warning:
        bg = colors.backgroundWarningSubtle;
        fgTitle = colors.textWarning;
        fgDesc = colors.textSecondary;
        iconColor = colors.textWarning;
        border = BorderSide(color: colors.textWarning.withValues(alpha: 0.3), width: 1.0);
        break;
      case MeayarAlertStyle.error:
        bg = colors.backgroundErrorSubtle;
        fgTitle = colors.textError;
        fgDesc = colors.textSecondary;
        iconColor = colors.textError;
        border = BorderSide(color: colors.borderError.withValues(alpha: 0.3), width: 1.0);
        break;
    }

    final shape = borderRadius ?? meayar.shapes.small;

    final Widget body = Padding(
      padding: const EdgeInsets.all(14.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          icon ??
              Icon(
                variant == MeayarAlertStyle.warning
                    ? MeayarIcons.warning
                    : variant == MeayarAlertStyle.error
                        ? MeayarIcons.error
                        : variant == MeayarAlertStyle.success
                            ? MeayarIcons.checkCircle
                            : MeayarIcons.info,
                size: 20.0,
                color: iconColor,
              ),
          const SizedBox(width: 12.0),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isolateLtr(title),
                  style: typography.textSmBold.copyWith(color: fgTitle),
                ),
                const SizedBox(height: 2.0),
                Text(
                  isolateLtr(description),
                  style: typography.textXs.copyWith(color: fgDesc),
                ),
                if (action != null) ...[
                  const SizedBox(height: 8.0),
                  action!,
                ],
              ],
            ),
          ),
          // Room for the close button stacked above (8 gap + 24).
          if (onDismiss != null) const SizedBox(width: 32.0),
        ],
      ),
    );

    return Container(
      decoration: BoxDecoration(
        color: bg,
        borderRadius: shape,
        border: border != null ? Border.fromBorderSide(border) : null,
      ),
      child: onDismiss == null
          ? body
          : Stack(
              children: [
                body,
                // 14 padding - (48 - 24) / 2 = 2
                PositionedDirectional(
                  top: 2.0,
                  end: 2.0,
                  child: MeayarTapTarget(
                    minWidth: 48.0,
                    child: Semantics(button: true, label: MeayarLocalizations.of(context).closeLabel, child: MeayarFocusRing(child: InkWell(
                      onTap: onDismiss,
                      borderRadius: meayar.shapes.extraSmall,
                      child: Padding(
                        padding: const EdgeInsets.all(4.0),
                        child: Icon(MeayarIcons.close, size: 16.0, color: fgDesc),
                      ),
                    ))),
                  ),
                ),
              ],
            ),
    );
  }
}

/// Type of floating toast notification.
enum MeayarToastType {
  success,
  error,
  warning,
  info,
}

/// Edge of the screen where [MeayarToast.show] places toasts.
enum MeayarToastPlacement {
  top,
  bottom,
}

/// Official MEAYAR Toast floating notification component.
class MeayarToast extends StatelessWidget {
  const MeayarToast({
    super.key,
    required this.title,
    this.description,
    this.type = MeayarToastType.success,
    this.onClose,
  });

  final String title;
  final String? description;
  final MeayarToastType type;
  final VoidCallback? onClose;

  static final Expando<_ToastStack> _stacks = Expando<_ToastStack>();

  /// Shows a toast above the app, stacked: the newest is on top and closing it
  /// reveals the one below. Up to two covered toasts peek out under it.
  ///
  /// [duration] defaults to 5 seconds, except [MeayarToastType.error] which
  /// stays until closed. Only the top toast counts down; a covered one restarts
  /// its full duration when revealed. [onClose] is called once when the toast
  /// is closed or expires.
  ///
  /// Returns a callback that dismisses this toast.
  static VoidCallback show(
    BuildContext context, {
    required String title,
    String? description,
    MeayarToastType type = MeayarToastType.success,
    Duration? duration,
    MeayarToastPlacement placement = MeayarToastPlacement.top,
    VoidCallback? onClose,
  }) {
    final overlay = Overlay.of(context, rootOverlay: true);
    final stack = _stacks[overlay] ??= _ToastStack();
    final items = stack.items[placement]!;
    late final _ToastData data;
    void dismiss() {
      if (!items.value.contains(data)) return;
      items.value = [...items.value]..remove(data);
      data.onClose?.call();
    }

    data = _ToastData(
      title: title,
      description: description,
      type: type,
      duration: duration ?? (type == MeayarToastType.error ? null : const Duration(seconds: 5)),
      onClose: onClose,
      dismiss: dismiss,
      theme: context.meayar,
      direction: Directionality.of(context),
    );
    items.value = [...items.value, data];

    // Re-inserting keeps the toasts above routes pushed since the last call.
    stack.entries[placement]?.remove();
    final entry = stack.entries[placement] ??= OverlayEntry(
      builder: (_) => _ToastHost(items: items, placement: placement),
    );
    overlay.insert(entry);
    return dismiss;
  }

  @override
  Widget build(BuildContext context) {
    final meayar = context.meayar;
    final colors = meayar.colors;
    final typography = meayar.typography;

    Color bg;
    Color borderCol;
    IconData icon;
    Color textCol;

    switch (type) {
      case MeayarToastType.success:
        bg = colors.backgroundSuccessSubtle;
        borderCol = colors.textSuccess.withValues(alpha: 0.3);
        icon = MeayarIcons.checkCircle;
        textCol = colors.textSuccess;
        break;
      case MeayarToastType.error:
        bg = colors.backgroundErrorSubtle;
        borderCol = colors.borderError.withValues(alpha: 0.4);
        icon = MeayarIcons.warning;
        textCol = colors.textError;
        break;
      case MeayarToastType.warning:
        bg = colors.backgroundWarningSubtle;
        borderCol = colors.textWarning.withValues(alpha: 0.3);
        icon = MeayarIcons.warning;
        textCol = colors.textWarning;
        break;
      case MeayarToastType.info:
        bg = colors.backgroundInfoSubtle;
        borderCol = colors.textInfo.withValues(alpha: 0.3);
        icon = MeayarIcons.info;
        textCol = colors.textInfo;
        break;
    }

    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(8.0),
      side: BorderSide(color: borderCol, width: 1.0),
    );

    final Widget body = Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(icon, size: 20.0, color: textCol),
            const SizedBox(width: 12.0),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    isolateLtr(title),
                    style: typography.textSmBold.copyWith(color: textCol),
                  ),
                  if (description != null) ...[
                    const SizedBox(height: 2.0),
                    Text(
                      isolateLtr(description!),
                      style: typography.textXs.copyWith(color: colors.textSecondary),
                    ),
                  ],
                ],
              ),
            ),
            // Room for the close button stacked above (8 gap + 24).
            if (onClose != null) const SizedBox(width: 32.0),
          ],
        ),
    );

    return Material(
      color: bg,
      shape: shape,
      elevation: 4.0,
      child: onClose == null
          ? body
          : ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 48.0),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  body,
                  // 16 padding - (48 - 24) / 2 = 4
                  PositionedDirectional(
                    end: 4.0,
                    child: MeayarTapTarget(
                      minWidth: 48.0,
                      child: Semantics(button: true, label: MeayarLocalizations.of(context).closeLabel, child: MeayarFocusRing(child: InkWell(
                        onTap: onClose,
                        borderRadius: BorderRadius.circular(4.0),
                        child: Padding(
                          padding: const EdgeInsets.all(4.0),
                          child: Icon(MeayarIcons.close, size: 16.0, color: colors.iconSecondary),
                        ),
                      ))),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}

class _ToastStack {
  final items = {
    for (final p in MeayarToastPlacement.values) p: ValueNotifier<List<_ToastData>>(const []),
  };
  final entries = <MeayarToastPlacement, OverlayEntry>{};
}

class _ToastData {
  _ToastData({
    required this.title,
    required this.description,
    required this.type,
    required this.duration,
    required this.onClose,
    required this.dismiss,
    required this.theme,
    required this.direction,
  });

  final String title;
  final String? description;
  final MeayarToastType type;
  final Duration? duration;
  final VoidCallback? onClose;
  final VoidCallback dismiss;
  final MeayarThemeData theme;
  final TextDirection direction;
}

class _ToastHost extends StatefulWidget {
  const _ToastHost({required this.items, required this.placement});

  final ValueNotifier<List<_ToastData>> items;
  final MeayarToastPlacement placement;

  @override
  State<_ToastHost> createState() => _ToastHostState();
}

class _ToastHostState extends State<_ToastHost> {
  _ToastData? _top;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    widget.items.addListener(_handleChange);
    _restartTimer();
  }

  @override
  void dispose() {
    widget.items.removeListener(_handleChange);
    _timer?.cancel();
    super.dispose();
  }

  void _handleChange() => setState(_restartTimer);

  void _restartTimer() {
    final top = widget.items.value.lastOrNull;
    if (top == _top) return;
    _top = top;
    _timer?.cancel();
    final duration = top?.duration;
    _timer = duration == null ? null : Timer(duration, top!.dismiss);
  }

  @override
  Widget build(BuildContext context) {
    final items = widget.items.value;
    final top = _top;
    final atTop = widget.placement == MeayarToastPlacement.top;
    final still = MediaQuery.disableAnimationsOf(context);

    return Positioned(
      left: 0,
      right: 0,
      top: atTop ? 0 : null,
      bottom: atTop ? null : MediaQuery.viewInsetsOf(context).bottom,
      child: SafeArea(
        minimum: const EdgeInsets.all(16.0),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 400.0),
            child: AnimatedSwitcher(
              duration: still ? Duration.zero : const Duration(milliseconds: 200),
              transitionBuilder: (child, animation) => FadeTransition(
                opacity: animation,
                child: SlideTransition(
                  position: Tween<Offset>(
                    begin: Offset(0, atTop ? -0.5 : 0.5),
                    end: Offset.zero,
                  ).animate(animation),
                  child: child,
                ),
              ),
              child: top == null
                  ? const SizedBox.shrink()
                  : KeyedSubtree(
                      key: ObjectKey(top),
                      child: _card(top, items),
                    ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _card(_ToastData top, List<_ToastData> items) {
    final covered = items.reversed.skip(1).take(2).toList();
    return MeayarTheme(
      data: top.theme,
      child: Directionality(
        textDirection: top.direction,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Semantics(
              container: true,
              liveRegion: true,
              child: MeayarToast(
                title: top.title,
                description: top.description,
                type: top.type,
                onClose: top.dismiss,
              ),
            ),
            for (final (depth, item) in covered.indexed)
              Container(
                height: 6.0,
                margin: EdgeInsets.symmetric(horizontal: 12.0 * (depth + 1)),
                decoration: BoxDecoration(
                  color: _edgeColor(item),
                  borderRadius: const BorderRadius.vertical(bottom: Radius.circular(8.0)),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Color _edgeColor(_ToastData item) {
    final colors = item.theme.colors;
    return switch (item.type) {
      MeayarToastType.success => colors.textSuccess,
      MeayarToastType.error => colors.textError,
      MeayarToastType.warning => colors.textWarning,
      MeayarToastType.info => colors.textInfo,
    };
  }
}
