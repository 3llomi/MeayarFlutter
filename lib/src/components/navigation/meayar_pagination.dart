import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';
import '../../core/icons/meayar_icons.dart';
import '../../core/localization/meayar_localizations.dart';
import '../../core/theme/meayar_theme.dart';
import '../../core/utils/meayar_numbering.dart';
import '../../core/widgets/meayar_tap_target.dart';
import '../../core/widgets/meayar_focus_ring.dart';

/// [1, -1, 4, 5, 6, -1, 20] around the current page, -1 being a gap.
/// Same windowing as the web `pageRange`.
List<int> _pageRange(int page, int total, int siblings) {
  final start = math.max(2, page - siblings);
  final end = math.min(total - 1, page + siblings);
  return [
    1,
    if (start > 2) -1,
    for (var i = start; i <= end; i++) i,
    if (end < total - 1) -1,
    if (total > 1) total,
  ];
}

/// Official MEAYAR Pagination control.
/// Features smart page boxes, optional text labels ("السابق" / "التالي"), smart ellipsis windowing, and direction-aware RTL/LTR support.
class MeayarPagination extends StatelessWidget {
  const MeayarPagination({
    super.key,
    required this.currentPage,
    required this.totalPages,
    @Deprecated('Use onPageChanged instead.') this.onPageSelected,
    this.onPageChanged,
    this.showLabels = false,
    this.previousLabel,
    this.nextLabel,
    this.numberingSystem = MeayarNumberingSystem.latin,
  });

  final int currentPage; // 1-based
  final int totalPages;
  @Deprecated('Use onPageChanged instead.')
  final ValueChanged<int>? onPageSelected;
  final ValueChanged<int>? onPageChanged;
  final bool showLabels;
  final String? previousLabel;
  final String? nextLabel;

  /// Digits of the page numbers.
  final MeayarNumberingSystem numberingSystem;

  void _selectPage(int page) {
    if (page < 1 || page > totalPages) return;
    onPageSelected?.call(page);
    onPageChanged?.call(page);
  }

  @override
  Widget build(BuildContext context) {
    final meayar = context.meayar;
    final colors = meayar.colors;
    final typography = meayar.typography;
    final loc = MeayarLocalizations.of(context);
    final effectivePreviousLabel = previousLabel ?? loc.paginationPrevious;
    final effectiveNextLabel = nextLabel ?? loc.paginationNext;

    final prevIcon =  MeayarIcons.chevronLeft;
    final nextIcon =  MeayarIcons.chevronRight;

    // Official 40 px buttons, each centred in its own 48 px touch slot. Slots
    // touch, so buttons are drawn 8 px apart and no tap area overlaps.
    const buttonSize = 40.0;
    const slotSize = 48.0;
    final textScaler = MediaQuery.textScalerOf(context);
    final textDirection = Directionality.of(context);
    // What Text() inherits (letter spacing) counts towards the width.
    final inherited = DefaultTextStyle.of(context).style;

    double textWidth(String text, TextStyle style) {
      final painter = TextPainter(
        text: TextSpan(text: text, style: inherited.merge(style)),
        textDirection: textDirection,
        textScaler: textScaler,
      )..layout();
      final width = painter.width;
      painter.dispose();
      return width;
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        // Official gap is 32; 24 lets "1 ... 10 ... 20" fit a 320 px screen.
        final gapWidth = constraints.maxWidth < 328.0 ? 24.0 : 32.0;
        final numberWidth = math.max(buttonSize, textWidth('$totalPages', typography.textSmBold) + 16.0);
        final numberSlot = numberWidth + slotSize - buttonSize;
        // A labelled button gets 4 px beside it instead of a wider slot.
        double stepWidth(String label, bool labelled) => labelled
            ? textWidth(label, typography.textSmMedium) + 16.0 + 4.0 + 24.0 + 4.0
            : slotSize;
        bool fits(List<int> pages, bool labelled) =>
            stepWidth(effectivePreviousLabel, labelled) +
                stepWidth(effectiveNextLabel, labelled) +
                pages.fold(0.0, (sum, p) => sum + (p == -1 ? gapWidth : numberSlot)) <=
            constraints.maxWidth;

        // Widest layout that fits: labels are dropped first, then the
        // neighbour pages, then the numbers ("10 / 20").
        final wide = totalPages <= 7
            ? List.generate(totalPages, (i) => i + 1)
            : _pageRange(currentPage, totalPages, 1);
        final narrow = _pageRange(currentPage, totalPages, 0);
        final labelled = showLabels && fits(wide, true);
        final visiblePages = labelled || fits(wide, false)
            ? wide
            : fits(narrow, false)
                ? narrow
                : null;

        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Previous Button (on start side)
            Semantics(button: true, enabled: currentPage > 1, label: loc.previousPageLabel, excludeSemantics: true, onTap: currentPage > 1 ? () => _selectPage(currentPage - 1) : null, child: MeayarTapTarget(minWidth: labelled ? 0.0 : slotSize, child: MeayarFocusRing(child: Material(
              color: colors.backgroundSurface,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(6.0),
                side: BorderSide(color: colors.borderSubtle, width: 1.0),
              ),
              child: InkWell(
                borderRadius: BorderRadius.circular(6.0),
                onTap: currentPage > 1 ? () => _selectPage(currentPage - 1) : null,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: labelled ? 12.0 : 0.0),
                  constraints: const BoxConstraints(minWidth: buttonSize, minHeight: buttonSize),
                  child: Center(
                    widthFactor: 1.0,
                    heightFactor: 1.0,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          prevIcon,
                          size: 16.0,
                          color: currentPage > 1 ? colors.iconPrimary : colors.iconDisabled,
                        ),
                        if (labelled) ...[
                          const SizedBox(width: 4.0),
                          Text(
                            effectivePreviousLabel,
                            style: typography.textSmMedium.copyWith(
                              color: currentPage > 1 ? colors.textPrimary : colors.textDisabled,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            )))),

            if (labelled) const SizedBox(width: 4.0),

            if (visiblePages == null)
              Flexible(
                child: Text(
                  numberingSystem.format('$currentPage / $totalPages'),
                  textDirection: TextDirection.ltr,
                  textAlign: TextAlign.center,
                  style: typography.textSmMedium.copyWith(color: colors.textPrimary),
                ),
              )
            else
              // Numbered Page Buttons with smart ellipsis
              ...List.generate(visiblePages.length, (i) {
                final pageNumber = visiblePages[i];
                if (pageNumber == -1) {
                  return SizedBox(
                    width: gapWidth,
                    child: Center(
                      heightFactor: 1.0,
                      child: Text(
                        '...',
                        style: typography.textSmMedium.copyWith(color: colors.textTertiary),
                      ),
                    ),
                  );
                }

                final isSelected = pageNumber == currentPage;

                return Semantics(
                  button: true,
                  selected: isSelected,
                  label: loc.pageLabel(pageNumber),
                  excludeSemantics: true,
                  onTap: () => _selectPage(pageNumber),
                  child: MeayarTapTarget(
                    minWidth: numberSlot,
                    child: MeayarFocusRing(
                      child: Material(
                        color: isSelected ? colors.backgroundBrand : colors.backgroundSurface,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(6.0),
                          side: isSelected
                              ? BorderSide.none
                              : BorderSide(color: colors.borderSubtle, width: 1.0),
                        ),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(6.0),
                          onTap: () => _selectPage(pageNumber),
                          child: Container(
                            width: numberWidth,
                            constraints: const BoxConstraints(minHeight: buttonSize),
                            child: Center(
                              heightFactor: 1.0,
                              child: Text(
                                numberingSystem.format('$pageNumber'),
                                style: (isSelected ? typography.textSmBold : typography.textSm).copyWith(
                                  color: isSelected ? colors.textInverse : colors.textPrimary,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              }),

            if (labelled) const SizedBox(width: 4.0),

            // Next Button (on end side)
            Semantics(button: true, enabled: currentPage < totalPages, label: loc.nextPageLabel, excludeSemantics: true, onTap: currentPage < totalPages ? () => _selectPage(currentPage + 1) : null, child: MeayarTapTarget(minWidth: labelled ? 0.0 : slotSize, child: MeayarFocusRing(child: Material(
              color: colors.backgroundSurface,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(6.0),
                side: BorderSide(color: colors.borderSubtle, width: 1.0),
              ),
              child: InkWell(
                borderRadius: BorderRadius.circular(6.0),
                onTap: currentPage < totalPages ? () => _selectPage(currentPage + 1) : null,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: labelled ? 12.0 : 0.0),
                  constraints: const BoxConstraints(minWidth: buttonSize, minHeight: buttonSize),
                  child: Center(
                    widthFactor: 1.0,
                    heightFactor: 1.0,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (labelled) ...[
                          Text(
                            effectiveNextLabel,
                            style: typography.textSmMedium.copyWith(
                              color: currentPage < totalPages ? colors.textPrimary : colors.textDisabled,
                            ),
                          ),
                          const SizedBox(width: 4.0),
                        ],
                        Icon(
                          nextIcon,
                          size: 16.0,
                          color: currentPage < totalPages ? colors.iconPrimary : colors.iconDisabled,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            )))),
          ],
        );
      },
    );
  }
}
