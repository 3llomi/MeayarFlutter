import 'package:flutter/widgets.dart';

/// Applies the web toolbar's high contrast mode (CSS `contrast(1.35)`) to
/// [child] while [enabled].
///
/// Wrap the whole app so pages and dialogs are all covered, and feed [enabled]
/// from [MeayarAccessibilityToolbar]:
///
/// ```dart
/// MaterialApp(
///   builder: (context, child) =>
///       MeayarHighContrast(enabled: highContrast, child: child!),
/// )
/// ```
class MeayarHighContrast extends StatelessWidget {
  const MeayarHighContrast({super.key, required this.enabled, required this.child});

  final bool enabled;
  final Widget child;

  // out = 1.35 * in - 0.175 * 255
  static const _filter = ColorFilter.matrix(<double>[
    1.35, 0, 0, 0, -44.625, //
    0, 1.35, 0, 0, -44.625, //
    0, 0, 1.35, 0, -44.625, //
    0, 0, 0, 1, 0,
  ]);

  static const _identity = ColorFilter.matrix(<double>[
    1, 0, 0, 0, 0, //
    0, 1, 0, 0, 0, //
    0, 0, 1, 0, 0, //
    0, 0, 0, 1, 0,
  ]);

  // Always in the tree: adding it on toggle would rebuild the app's state.
  @override
  Widget build(BuildContext context) =>
      ColorFiltered(colorFilter: enabled ? _filter : _identity, child: child);
}
