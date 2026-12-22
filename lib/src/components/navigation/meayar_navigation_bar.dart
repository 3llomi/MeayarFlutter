import 'package:material_ui/material_ui.dart';
import '../../core/theme/meayar_theme.dart';
import '../../core/widgets/meayar_focus_ring.dart';

/// Item descriptor for [MeayarNavigationBar].
class MeayarNavigationItem {
  const MeayarNavigationItem({
    required this.title,
    required this.icon,
    this.selectedIcon,
    this.badgeCount,
  });

  final String title;
  final IconData icon;
  final IconData? selectedIcon;
  final int? badgeCount;
}

/// Official MEAYAR Bottom Navigation Bar with Syrian pine green active indicators and badges.
class MeayarNavigationBar extends StatelessWidget {
  const MeayarNavigationBar({
    super.key,
    required this.items,
    required this.selectedIndex,
    required this.onItemSelected,
  });

  final List<MeayarNavigationItem> items;
  final int selectedIndex;
  final ValueChanged<int> onItemSelected;

  @override
  Widget build(BuildContext context) {
    final meayar = context.meayar;
    final colors = meayar.colors;
    final typography = meayar.typography;

    return Container(
      decoration: BoxDecoration(
        color: colors.backgroundSurface,
        border: Border(top: BorderSide(color: colors.borderSubtle, width: 1.0)),
      ),
      child: SafeArea(
        top: false,
        // Labels are capped at 1.3 like Material's NavigationBar; the bar grows.
        child: MediaQuery.withClampedTextScaling(
          maxScaleFactor: 1.3,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 64.0),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: List.generate(items.length, (index) {
                  final item = items[index];
                  final isSelected = selectedIndex == index;
                  final itemColor = isSelected ? colors.textBrand : colors.textTertiary;

                  return Expanded(
                    child: Semantics(button: true, selected: isSelected, child: MeayarFocusRing(borderRadius: const BorderRadius.all(Radius.circular(8.0)), child: InkWell(
                      onTap: () => onItemSelected(index),
                      borderRadius: const BorderRadius.all(Radius.circular(8.0)),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4.0),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Stack(
                              clipBehavior: Clip.none,
                              alignment: Alignment.center,
                              children: [
                                AnimatedContainer(
                                  duration: const Duration(milliseconds: 200),
                                  padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 4.0),
                                  decoration: BoxDecoration(
                                    color: isSelected ? colors.backgroundBrandSubtle : Colors.transparent,
                                    borderRadius: const BorderRadius.all(Radius.circular(12.0)),
                                  ),
                                  child: Icon(
                                    isSelected ? (item.selectedIcon ?? item.icon) : item.icon,
                                    size: 22.0,
                                    color: itemColor,
                                  ),
                                ),
                                if (item.badgeCount != null && item.badgeCount! > 0)
                                  PositionedDirectional(
                                    top: -2.0,
                                    end: -2.0,
                                    child: Container(
                                      constraints: const BoxConstraints(minWidth: 16.0, minHeight: 16.0),
                                      padding: const EdgeInsets.symmetric(horizontal: 4.0),
                                      decoration: BoxDecoration(
                                        color: colors.backgroundError,
                                        borderRadius: const BorderRadius.all(Radius.circular(999.0)),
                                      ),
                                      child: Center(
                                        widthFactor: 1.0,
                                        heightFactor: 1.0,
                                        child: Text(
                                          item.badgeCount! > 99 ? '99+' : '${item.badgeCount}',
                                           textDirection: TextDirection.ltr,
                                          style: typography.text2xs.copyWith(color: colors.textInverse),
                                        ),
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                            const SizedBox(height: 2.0),
                            Text(
                              item.title,
                              style: (isSelected ? typography.textXsMedium : typography.textXs)
                                  .copyWith(color: itemColor),
                              textAlign: TextAlign.center,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                    ))),
                  );
                }),
              ),
            ),
            ),
        ),
      ),
    );
  }
}
