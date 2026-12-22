import 'package:flutter/widgets.dart';

/// The official focus ring (2px white, then 2px #094239, in both modes), drawn
/// around [child] while it or a descendant has keyboard focus.
class MeayarFocusRing extends StatefulWidget {
  const MeayarFocusRing({
    super.key,
    this.borderRadius = const BorderRadius.all(Radius.circular(6.0)),
    this.inset = false,
    this.fromAncestor = false,
    required this.child,
  });

  final BorderRadius borderRadius;

  /// Draws inside the bounds, for controls whose ancestor clips.
  final bool inset;

  /// The focus node is above this widget, as with a [PopupMenuItem] child.
  final bool fromAncestor;
  final Widget child;

  @override
  State<MeayarFocusRing> createState() => _MeayarFocusRingState();
}

class _MeayarFocusRingState extends State<MeayarFocusRing> {
  bool _focused = false;

  @override
  void initState() {
    super.initState();
    FocusManager.instance.addHighlightModeListener(_handleHighlightMode);
  }

  @override
  void dispose() {
    FocusManager.instance.removeHighlightModeListener(_handleHighlightMode);
    super.dispose();
  }

  void _handleHighlightMode(FocusHighlightMode mode) {
    if (_focused || widget.fromAncestor) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final visible = (widget.fromAncestor ? Focus.of(context).hasPrimaryFocus : _focused) &&
        FocusManager.instance.highlightMode == FocusHighlightMode.traditional;
    return Focus(
      canRequestFocus: false,
      skipTraversal: true,
      includeSemantics: false,
      onFocusChange: (focused) => setState(() => _focused = focused),
      child: CustomPaint(
        foregroundPainter: visible ? _RingPainter(widget.borderRadius, widget.inset) : null,
        child: widget.child,
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  const _RingPainter(this.borderRadius, this.inset);

  final BorderRadius borderRadius;
  final bool inset;

  @override
  void paint(Canvas canvas, Size size) {
    final box = borderRadius.toRRect(Offset.zero & size);
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;
    canvas.drawRRect(box.inflate(inset ? -3.0 : 1.0), paint..color = const Color(0xFFFFFFFF));
    canvas.drawRRect(box.inflate(inset ? -1.0 : 3.0), paint..color = const Color(0xFF094239));
  }

  @override
  bool shouldRepaint(_RingPainter old) => borderRadius != old.borderRadius || inset != old.inset;
}
