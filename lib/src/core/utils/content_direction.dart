import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart' show Bidi;

/// Direction of caller-provided [text] taken from its own characters, so signed
/// numbers such as `+12%` or `99+` are not reordered in a right-to-left layout.
TextDirection contentDirection(String text) =>
    Bidi.detectRtlDirectionality(text) ? TextDirection.rtl : TextDirection.ltr;
