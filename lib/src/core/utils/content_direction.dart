import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart' show Bidi;

/// Direction of caller-provided [text] taken from its own characters, so signed
/// numbers such as `+12%` or `99+` are not reordered in a right-to-left layout.
TextDirection contentDirection(String text) =>
    Bidi.detectRtlDirectionality(text) ? TextDirection.rtl : TextDirection.ltr;

final _ltrRuns = RegExp(r'#[0-9A-Za-z]+|\d+(?:[.,]\d+)*[ \u00A0]?[KMGT]B\b');

/// Keeps references such as `#94821` and sizes such as `10 MB` in their own
/// order inside right-to-left [text], by wrapping each in a Unicode isolate.
String isolateLtr(String text) => Bidi.hasAnyRtl(text)
    ? text.replaceAllMapped(_ltrRuns, (m) => '\u2066${m[0]}\u2069')
    : text;
