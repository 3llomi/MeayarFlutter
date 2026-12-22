import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import '../../core/theme/meayar_theme.dart';
import '../../core/widgets/meayar_tap_target.dart';
import '../../core/widgets/meayar_focus_ring.dart';

enum MeayarTabStyle {
  line,
  pill,
}

/// Official MEAYAR Tabs component with line and pill styles.
class MeayarTabs extends StatelessWidget {
  const MeayarTabs({
    super.key,
    required this.tabs,
    required this.selectedIndex,
    required this.onTabSelected,
    MeayarTabStyle? variant,
    @Deprecated('Use variant instead.') MeayarTabStyle? style,
  }) : variant = variant ?? style ?? MeayarTabStyle.line;

  final List<String> tabs;
  final int selectedIndex;
  final ValueChanged<int> onTabSelected;
  final MeayarTabStyle variant;

  /// Old name of [variant].
  @Deprecated('Use variant instead.')
  MeayarTabStyle get style => variant;

  @override
  Widget build(BuildContext context) {
    final meayar = context.meayar;
    final colors = meayar.colors;
    final typography = meayar.typography;

    if (variant == MeayarTabStyle.pill) {
      return Stack(
        children: [
          Positioned.fill(
            top: 2.0,
            bottom: 2.0,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: colors.backgroundSubtle,
                borderRadius: meayar.shapes.medium,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4.0),
            child: _row(context, typography.textSmMedium, (index, fit) {
            final isSelected = selectedIndex == index;
            // Matched-RGB alpha interpolation avoids interpolating through dark grey
            final targetBg = isSelected
                ? colors.backgroundSurface
                : colors.backgroundSurface.withValues(alpha: 0.0);
            final targetText = isSelected ? colors.textBrand : colors.textTertiary;

            return fit(
              MeayarTapTarget(child: Semantics(button: true, selected: isSelected, child: MeayarFocusRing(borderRadius: meayar.shapes.small, child: AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                decoration: BoxDecoration(
                  color: targetBg,
                  borderRadius: meayar.shapes.small,
                ),
                child: InkWell(
                  onTap: () => onTabSelected(index),
                  borderRadius: meayar.shapes.small,
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 8.0, horizontal: fit == _scrolled ? 12.0 : 0.0),
                    child: Center(
                      child: AnimatedDefaultTextStyle(
                        duration: const Duration(milliseconds: 150),
                        style: typography.textSmMedium.copyWith(color: targetText),
                        child: Text(tabs[index]),
                      ),
                    ),
                  ),
                ),
              )))),
            );
          }),
          ),
        ],
      );
    }

    // Line Style (Underline)
    return Container(
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: colors.borderSubtle, width: 1.0)),
      ),
      child: _row(context, typography.textSmMedium, (index, fit) {
          final isSelected = selectedIndex == index;
          final targetText = isSelected ? colors.textBrand : colors.textTertiary;
          final targetLine = isSelected
              ? colors.borderBrand
              : colors.borderBrand.withValues(alpha: 0.0);

          return fit(
            Semantics(button: true, selected: isSelected, child: MeayarFocusRing(inset: true, child: InkWell(
              onTap: () => onTabSelected(index),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                padding: EdgeInsets.symmetric(vertical: 13.0, horizontal: fit == _scrolled ? 12.0 : 0.0),
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: targetLine,
                      width: 2.0,
                    ),
                  ),
                ),
                child: Center(
                  child: AnimatedDefaultTextStyle(
                    duration: const Duration(milliseconds: 150),
                    style: typography.textSmMedium.copyWith(color: targetText),
                    child: Text(tabs[index]),
                  ),
                ),
              ),
            ))),
          );
        }),
    );
  }

  static Widget _shared(Widget tab) => Expanded(child: tab);
  static Widget _scrolled(Widget tab) => tab;

  /// Equal-width tabs; a scrolling row of natural widths when an equal share
  /// would split a word.
  Widget _row(
    BuildContext context,
    TextStyle style,
    Widget Function(int index, Widget Function(Widget) fit) tab,
  ) {
    final painter = TextPainter(
      textDirection: Directionality.of(context),
      textScaler: MediaQuery.textScalerOf(context),
    );
    var longestWord = 0.0;
    for (final label in tabs) {
      for (final word in label.split(RegExp(r'\s+'))) {
        painter
          ..text = TextSpan(text: word, style: DefaultTextStyle.of(context).style.merge(style))
          ..layout();
        longestWord = math.max(longestWord, painter.width);
      }
    }
    painter.dispose();

    return LayoutBuilder(builder: (context, constraints) {
      final fits = longestWord <= constraints.maxWidth / tabs.length;
      final fit = fits ? _shared : _scrolled;
      final row = Row(children: List.generate(tabs.length, (index) => tab(index, fit)));
      return fits ? row : SingleChildScrollView(scrollDirection: Axis.horizontal, child: row);
    });
  }
}
