import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';
import '../../core/theme/meayar_theme.dart';

import '../../core/widgets/meayar_tap_target.dart';
import '../../core/widgets/meayar_focus_ring.dart';
/// Official MEAYAR Tooltip component.
/// Can be rendered as a standalone visual bubble (`text` + optional `icon`),
/// or as an interactive wrapper around a `child` widget with hover/long-press behavior.
class MeayarTooltip extends StatelessWidget {
  const MeayarTooltip({
    super.key,
    @Deprecated('Use message instead.') this.text,
    this.message,
    this.icon,
    this.child,
    this.backgroundColor,
    this.contentColor,
    this.waitDuration = const Duration(milliseconds: 500),
  }) : assert(text != null || message != null, 'message must be provided');

  @Deprecated('Use message instead.')
  final String? text;
  final String? message;
  final IconData? icon;
  final Widget? child;
  final Color? backgroundColor;
  final Color? contentColor;
  final Duration waitDuration;

  String get _effectiveText => text ?? message!;

  @override
  Widget build(BuildContext context) {
    final meayar = context.meayar;
    final colors = meayar.colors;
    final typography = meayar.typography;

    final bg = backgroundColor ?? colors.backgroundInverse;
    final fg = contentColor ?? colors.textInverse;

    // Official web tooltip is at most 320 wide; long text wraps.
    const maxWidth = BoxConstraints(maxWidth: 320.0);

    final bubble = Material(
      color: bg,
      borderRadius: BorderRadius.circular(6.0),
      elevation: 4.0,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 6.0),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 14.0, color: fg),
              const SizedBox(width: 6.0),
            ],
            Flexible(
              child: Text(
                _effectiveText,
                style: typography.textXsMedium.copyWith(color: fg),
              ),
            ),
          ],
        ),
      ),
    );

    if (child == null) {
      return ConstrainedBox(constraints: maxWidth, child: bubble);
    }

    return Tooltip(
      message: _effectiveText,
      constraints: maxWidth.copyWith(minHeight: 32.0),
      waitDuration: waitDuration,
      padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 6.0),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(6.0),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.15),
            blurRadius: 4.0,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      textStyle: typography.textXsMedium.copyWith(color: fg),
      child: child!,
    );
  }
}

/// Interactive Tooltip Anchor Box that reveals a tooltip bubble on click.
class MeayarTooltipBox extends StatefulWidget {
  const MeayarTooltipBox({
    super.key,
    required this.tooltipText,
    this.icon,
    required this.child,
  });

  final String tooltipText;
  final IconData? icon;
  final Widget child;

  @override
  State<MeayarTooltipBox> createState() => _MeayarTooltipBoxState();
}

class _MeayarTooltipBoxState extends State<MeayarTooltipBox> {
  OverlayEntry? _overlayEntry;

  void _showTooltip() {
    if (_overlayEntry != null) {
      _hideTooltip();
      return;
    }

    final renderBox = context.findRenderObject() as RenderBox?;
    if (renderBox == null) return;

    final overlay = Overlay.of(context);
    final anchor = renderBox.localToGlobal(Offset.zero, ancestor: overlay.context.findRenderObject()) &
        renderBox.size;

    _overlayEntry = OverlayEntry(
      builder: (context) => Listener(
        behavior: HitTestBehavior.translucent,
        onPointerDown: (_) => _hideTooltip(),
        child: CustomSingleChildLayout(
          delegate: _TooltipPosition(
            anchor,
            // 8 px margin, inside notches and above the keyboard.
            MediaQuery.paddingOf(context) + MediaQuery.viewInsetsOf(context) + const EdgeInsets.all(8.0),
          ),
          child: MeayarTooltip(
            message: widget.tooltipText,
            icon: widget.icon,
          ),
        ),
      ),
    );

    overlay.insert(_overlayEntry!);
  }

  void _hideTooltip() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }

  @override
  void dispose() {
    _hideTooltip();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MeayarHitSlop(
      child: Semantics(
        button: true,
        tooltip: widget.tooltipText,
        child: MeayarTapTarget(
          child: MeayarFocusRing(
            child: Material(
              type: MaterialType.transparency,
              child: InkWell(onTap: _showTooltip, child: widget.child),
            ),
          ),
        ),
      ),
    );
  }
}

/// Centred above the anchor, below it when there is no room, kept on screen.
class _TooltipPosition extends SingleChildLayoutDelegate {
  _TooltipPosition(this.anchor, this.margin);

  /// Official web tooltip offset.
  static const _offset = 10.0;

  final Rect anchor;
  final EdgeInsets margin;

  @override
  BoxConstraints getConstraintsForChild(BoxConstraints constraints) =>
      constraints.deflate(margin).loosen();

  @override
  Offset getPositionForChild(Size size, Size childSize) {
    final maxX = size.width - margin.right - childSize.width;
    final maxY = size.height - margin.bottom - childSize.height;
    final x = math.max(margin.left, math.min(anchor.center.dx - childSize.width / 2, maxX));
    final above = anchor.top - _offset - childSize.height;
    final y = above >= margin.top ? above : math.min(anchor.bottom + _offset, maxY);
    return Offset(x, y);
  }

  @override
  bool shouldRelayout(_TooltipPosition old) => anchor != old.anchor || margin != old.margin;
}
