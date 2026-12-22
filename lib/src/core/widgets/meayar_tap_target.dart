import 'dart:math' as math;

import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';

/// Reserves at least [minHeight] around [child] without changing how the child
/// is drawn. Taps in the reserved margin go to the child's nearest point, so
/// segmented controls keep their horizontal position.
///
/// Width is not reserved by default, because that wraps rows: use
/// [MeayarHitSlop] for it. Set [minWidth] only where nothing can be pushed.
class MeayarTapTarget extends SingleChildRenderObjectWidget {
  const MeayarTapTarget({
    super.key,
    this.minWidth = 0.0,
    this.minHeight = 48.0,
    this.border = 0.0,
    required Widget super.child,
  });

  final double minWidth;
  final double minHeight;

  /// Width of a drawn border inside [child]; taps on it count as margin.
  final double border;

  @override
  RenderObject createRenderObject(BuildContext context) =>
      _RenderTapTarget(Size(minWidth, minHeight), border, Directionality.of(context));

  @override
  void updateRenderObject(BuildContext context, covariant RenderObject renderObject) {
    (renderObject as _RenderTapTarget)
      ..minSize = Size(minWidth, minHeight)
      ..border = border
      ..textDirection = Directionality.of(context);
  }
}

class _RenderTapTarget extends RenderShiftedBox {
  _RenderTapTarget(this._minSize, this.border, this._textDirection) : super(null);

  /// Only read while hit testing.
  double border;

  Size _minSize;
  set minSize(Size value) {
    if (value == _minSize) return;
    _minSize = value;
    markNeedsLayout();
  }

  TextDirection _textDirection;
  set textDirection(TextDirection value) {
    if (value == _textDirection) return;
    _textDirection = value;
    markNeedsLayout();
  }

  @override
  double computeMinIntrinsicWidth(double height) =>
      math.max(super.computeMinIntrinsicWidth(height), _minSize.width);

  @override
  double computeMaxIntrinsicWidth(double height) =>
      math.max(super.computeMaxIntrinsicWidth(height), _minSize.width);

  @override
  double computeMinIntrinsicHeight(double width) =>
      math.max(super.computeMinIntrinsicHeight(width), _minSize.height);

  @override
  double computeMaxIntrinsicHeight(double width) =>
      math.max(super.computeMaxIntrinsicHeight(width), _minSize.height);

  Size _sizeFor(Size childSize) => constraints.constrain(Size(
        math.max(childSize.width, _minSize.width),
        math.max(childSize.height, _minSize.height),
      ));

  Offset _offsetFor(Size size, Size childSize) =>
      Alignment.center.resolve(_textDirection).alongOffset(size - childSize as Offset);

  @override
  Size computeDryLayout(BoxConstraints constraints) {
    final childSize = child!.getDryLayout(constraints);
    return constraints.constrain(Size(
      math.max(childSize.width, _minSize.width),
      math.max(childSize.height, _minSize.height),
    ));
  }

  @override
  double? computeDryBaseline(BoxConstraints constraints, TextBaseline baseline) {
    final distance = child!.getDryBaseline(constraints, baseline);
    if (distance == null) return null;
    final childSize = child!.getDryLayout(constraints);
    return distance + (getDryLayout(constraints).height - childSize.height) / 2;
  }

  @override
  void performLayout() {
    child!.layout(constraints, parentUsesSize: true);
    size = _sizeFor(child!.size);
    (child!.parentData! as BoxParentData).offset = _offsetFor(size, child!.size);
  }

  @override
  bool hitTest(BoxHitTestResult result, {required Offset position}) {
    if (!size.contains(position)) return false;
    final box = (child!.parentData! as BoxParentData).offset & child!.size;
    final inner = box.deflate(border);
    if (inner.contains(position) && super.hitTest(result, position: position)) return true;
    final nearest = Offset(
      position.dx.clamp(inner.left + 0.01, inner.right - 0.01),
      inner.center.dy,
    );
    final local = nearest - box.topLeft;
    return result.addWithRawTransform(
      transform: MatrixUtils.forceToPoint(local),
      position: local,
      hitTest: (result, position) => child!.hitTest(result, position: local),
    );
  }
}

/// Enlarges only the hit area of [child], up to [minSize] per axis: layout and
/// painting stay the same. The default 8px per side never covers a neighbour
/// that is 8px away. The area only receives taps inside ancestors that
/// are at least as large; a [MeayarHitHost] above delivers it anywhere within
/// the host's own bounds.
class MeayarHitSlop extends SingleChildRenderObjectWidget {
  const MeayarHitSlop({
    super.key,
    this.minSize = 48.0,
    this.maxStart = 8.0,
    this.maxEnd = 8.0,
    required Widget super.child,
  });

  final double minSize;

  /// How far the area may reach past the child's start and end edges.
  final double maxStart;
  final double maxEnd;

  @override
  RenderObject createRenderObject(BuildContext context) =>
      _RenderHitSlop(minSize, maxStart, maxEnd, Directionality.of(context));

  @override
  void updateRenderObject(BuildContext context, covariant RenderObject renderObject) {
    (renderObject as _RenderHitSlop)
      ..minSize = minSize
      ..maxStart = maxStart
      ..maxEnd = maxEnd
      ..textDirection = Directionality.of(context);
  }
}

// The fields are only read while hit testing, so setting them needs no relayout.
class _RenderHitSlop extends RenderProxyBox {
  _RenderHitSlop(this.minSize, this.maxStart, this.maxEnd, this.textDirection);

  double minSize;
  double maxStart;
  double maxEnd;
  TextDirection textDirection;
  _RenderHitHost? _host;

  @override
  void attach(PipelineOwner owner) {
    super.attach(owner);
    var ancestor = parent;
    while (ancestor != null && ancestor is! _RenderHitHost) {
      ancestor = ancestor.parent;
    }
    _host = ancestor as _RenderHitHost?;
    _host?._slops.add(this);
  }

  @override
  void detach() {
    _host?._slops.remove(this);
    _host = null;
    super.detach();
  }

  Rect get _area {
    final extra = math.max(0.0, minSize - size.width);
    final end = math.min(math.max(extra / 2, extra - maxStart), maxEnd);
    final start = math.min(extra - end, maxStart);
    final rtl = textDirection == TextDirection.rtl;
    final vertical = math.max(0.0, minSize - size.height) / 2;
    return Rect.fromLTRB(
      -(rtl ? end : start),
      -vertical,
      size.width + (rtl ? start : end),
      size.height + vertical,
    );
  }

  Offset _nearest(Offset position) => Offset(
        position.dx.clamp(0.01, size.width - 0.01),
        size.height / 2,
      );

  // Under a host only the host hands out margins, so that one control's margin
  // never takes taps drawn on its neighbour.
  @override
  bool hitTest(BoxHitTestResult result, {required Offset position}) {
    if (_host != null) return super.hitTest(result, position: position);
    if (!_area.contains(position)) return false;
    final nearest = _nearest(position);
    return result.addWithRawTransform(
      transform: MatrixUtils.forceToPoint(nearest),
      position: position,
      hitTest: (result, _) => super.hitTest(result, position: nearest),
    );
  }
}

/// Delivers taps in the margin of any [MeayarHitSlop] below it, even where a
/// Row or Padding in between is too small to forward them.
class MeayarHitHost extends SingleChildRenderObjectWidget {
  const MeayarHitHost({super.key, required Widget super.child});

  @override
  RenderObject createRenderObject(BuildContext context) => _RenderHitHost();
}

class _RenderHitHost extends RenderProxyBox {
  final _slops = <_RenderHitSlop>[];

  @override
  bool hitTest(BoxHitTestResult result, {required Offset position}) {
    if (!size.contains(position)) return false;
    _RenderHitSlop? margin;
    // Later children paint on top, so they win where two margins meet.
    for (final slop in _slops.reversed) {
      final local = slop.globalToLocal(localToGlobal(position));
      if ((Offset.zero & slop.size).contains(local)) return super.hitTest(result, position: position);
      if (margin == null && slop._area.contains(local)) margin = slop;
    }
    if (margin != null) {
      // Replay the tap on the control through the normal path, so everything in
      // between (Tooltip, IgnorePointer, Offstage) treats it like a direct tap.
      final target = MatrixUtils.transformPoint(
        margin.getTransformTo(this),
        margin._nearest(margin.globalToLocal(localToGlobal(position))),
      );
      final found = result.addWithRawTransform(
        transform: MatrixUtils.forceToPoint(target),
        position: position,
        hitTest: (result, _) => super.hitTest(result, position: target),
      );
      if (found) return true;
    }
    return super.hitTest(result, position: position);
  }
}
