import 'package:material_ui/material_ui.dart';
import '../../core/localization/meayar_localizations.dart';
import '../../core/theme/meayar_theme.dart';
import '../buttons/meayar_button.dart';

/// Official MEAYAR Dialog helper functions and widget.
class MeayarDialog extends StatelessWidget {
  const MeayarDialog({
    super.key,
    required this.title,
    this.description,
    this.content,
    this.confirmText,
    this.cancelText,
    this.showCancel = true,
    this.onConfirm,
    this.onCancel,
    this.icon,
    this.isDestructive = false,
    this.pinActions = false,
  });

  final String title;
  final String? description;
  final Widget? content;

  /// Defaults to [MeayarLocalizations.dialogConfirm].
  final String? confirmText;

  /// Defaults to [MeayarLocalizations.dialogCancel].
  final String? cancelText;
  final bool showCancel;
  final VoidCallback? onConfirm;
  final VoidCallback? onCancel;
  final Widget? icon;
  final bool isDestructive;

  /// Keeps the action buttons visible while the rest of the dialog scrolls.
  /// By default the whole dialog scrolls, actions included.
  final bool pinActions;

  /// Convenience static method to show a MEAYAR modal dialog.
  static Future<T?> show<T>({
    required BuildContext context,
    required String title,
    String? description,
    Widget? content,
    String? confirmText,
    String? cancelText,
    bool showCancel = true,
    VoidCallback? onConfirm,
    VoidCallback? onCancel,
    Widget? icon,
    bool isDestructive = false,
  }) {
    return showDialog<T>(
      context: context,
      builder: (dialogContext) {
        return MeayarDialog(
          title: title,
          description: description,
          content: content,
          confirmText: confirmText,
          cancelText: cancelText,
          showCancel: showCancel,
          icon: icon,
          isDestructive: isDestructive,
          onConfirm: () {
            Navigator.pop(dialogContext);
            onConfirm?.call();
          },
          onCancel: () {
            Navigator.pop(dialogContext);
            onCancel?.call();
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final meayar = context.meayar;
    final colors = meayar.colors;
    final typography = meayar.typography;
    final loc = MeayarLocalizations.of(context);
    final effectiveConfirmText = confirmText ?? loc.dialogConfirm;
    final effectiveCancelText = showCancel ? (cancelText ?? loc.dialogCancel) : null;

    return Dialog(
      backgroundColor: colors.backgroundSurface,
      shape: RoundedRectangleBorder(borderRadius: meayar.shapes.extraLarge),
      elevation: 4.0,
      // Official web overlay padding.
      insetPadding: const EdgeInsets.all(16.0),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420.0),
        child: _layout(
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (icon != null) ...[
                Container(
                  width: 44.0,
                  height: 44.0,
                  decoration: BoxDecoration(
                    color: isDestructive ? colors.backgroundErrorSubtle : colors.backgroundBrandSubtle,
                    borderRadius: meayar.shapes.medium,
                  ),
                  alignment: Alignment.center,
                  child: icon,
                ),
                const SizedBox(height: 16.0),
              ],
              Semantics(namesRoute: true, header: true, child: Text(
                title,
                style: typography.heading2xs.copyWith(color: colors.textPrimary),
              )),
              if (description != null) ...[
                const SizedBox(height: 8.0),
                Text(
                  description!,
                  style: typography.textSm.copyWith(color: colors.textSecondary),
                ),
              ],
              if (content != null) ...[
                const SizedBox(height: 16.0),
                content!,
              ],
            ],
          ),
          OverflowBar(
            alignment: MainAxisAlignment.end,
            overflowAlignment: OverflowBarAlignment.end,
            spacing: 8.0,
            overflowSpacing: 8.0,
            children: [
              if (effectiveCancelText != null)
                MeayarButton(
                  text: effectiveCancelText,
                  onPressed: onCancel ?? () => Navigator.pop(context),
                  variant: MeayarButtonVariant.outlined,
                  size: MeayarButtonSize.sm,
                ),
              MeayarButton(
                text: effectiveConfirmText,
                onPressed: onConfirm,
                variant: isDestructive
                    ? MeayarButtonVariant.destructive
                    : MeayarButtonVariant.primary,
                size: MeayarButtonSize.sm,
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// The whole dialog scrolls when the screen is short, like the web Modal.
  /// A Flexible/Expanded [content] needs a bounded height and scrolls itself.
  Widget _layout(Widget body, Widget actions) {
    const padding = EdgeInsets.all(24.0);
    final all = pinActions
        ? body
        : Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (content is Flexible) Flexible(child: body) else body,
              const SizedBox(height: 24.0),
              actions,
            ],
          );
    final scrolled = content is Flexible
        ? Padding(padding: padding, child: all)
        : SingleChildScrollView(primary: false, padding: padding, child: all);
    if (!pinActions) return scrolled;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Flexible(child: scrolled),
        Padding(
          padding: const EdgeInsets.fromLTRB(24.0, 0.0, 24.0, 24.0),
          child: Align(
            alignment: AlignmentDirectional.centerEnd,
            heightFactor: 1.0,
            child: actions,
          ),
        ),
      ],
    );
  }
}
