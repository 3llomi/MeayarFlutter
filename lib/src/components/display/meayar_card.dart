import 'package:material_ui/material_ui.dart';
import '../../core/localization/meayar_localizations.dart';
import '../../core/theme/meayar_theme.dart';
import '../buttons/meayar_button.dart';
import 'meayar_tag.dart';
import '../../core/widgets/meayar_focus_ring.dart';

/// Metadata item for Syrian public service cards.
class MeayarServiceMeta {
  const MeayarServiceMeta({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;
}

/// Standard MEAYAR Card container for content modules.
class MeayarCard extends StatelessWidget {
  const MeayarCard({
    super.key,
    required this.child,
    this.onTap,
    this.padding = const EdgeInsets.all(16.0),
    this.backgroundColor,
    this.borderColor,
    this.borderRadius,
    this.elevation = 0.0,
  });

  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;
  final Color? backgroundColor;
  final Color? borderColor;
  final BorderRadius? borderRadius;
  final double elevation;

  @override
  Widget build(BuildContext context) {
    final meayar = context.meayar;
    final colors = meayar.colors;
    final shape = RoundedRectangleBorder(
      borderRadius: borderRadius ?? meayar.shapes.large,
      side: BorderSide(color: borderColor ?? colors.borderSubtle, width: 1.0),
    );

    final card = Material(
      color: backgroundColor ?? colors.backgroundSurface,
      shape: shape,
      elevation: elevation,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        customBorder: shape,
        child: Padding(
          padding: padding,
          child: child,
        ),
      ),
    );
    // Without [onTap] the ring would light up for buttons inside the card.
    if (onTap == null) return card;
    return MeayarFocusRing(borderRadius: borderRadius ?? meayar.shapes.large, child: card);
  }
}

/// Official MEAYAR Service Card (بطاقة الخدمة الحكومية).
/// Tailored for Syrian government and public service portals.
class MeayarServiceCard extends StatelessWidget {
  const MeayarServiceCard({
    super.key,
    required this.title,
    required this.description,
    required this.onStartService,
    this.onViewDetails,
    this.startServiceText,
    this.viewDetailsText,
    this.tagText,
    this.tagColor = MeayarTagColor.primary,
    this.metaList = const [],
    this.icon,
  });

  final String title;
  final String description;
  final VoidCallback onStartService;
  final VoidCallback? onViewDetails;

  /// Defaults to [MeayarLocalizations.cardStartService].
  final String? startServiceText;

  /// Defaults to [MeayarLocalizations.cardViewDetails].
  final String? viewDetailsText;
  final String? tagText;
  final MeayarTagColor tagColor;
  final List<MeayarServiceMeta> metaList;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final meayar = context.meayar;
    final colors = meayar.colors;
    final typography = meayar.typography;
    final loc = MeayarLocalizations.of(context);
    final effectiveStart = startServiceText ?? loc.cardStartService;
    final effectiveDetails = viewDetailsText ?? loc.cardViewDetails;

    return Container(
      decoration: BoxDecoration(
        color: colors.backgroundSurface,
        borderRadius: meayar.shapes.large,
        border: Border.all(color: colors.borderSubtle, width: 1.0),
      ),
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header: Icon + Tag
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              if (icon != null)
                Container(
                  width: 44.0,
                  height: 44.0,
                  decoration: BoxDecoration(
                    color: colors.backgroundBrandSubtle,
                    borderRadius: meayar.shapes.small,
                  ),
                  child: Icon(icon, color: colors.iconBrand, size: 24.0),
                )
              else
                const SizedBox.shrink(),
              if (tagText != null) ...[
                const SizedBox(width: 12.0),
                Flexible(
                  child: MeayarTag(
                    text: tagText!,
                    color: tagColor,
                    hierarchy: MeayarTagHierarchy.secondary,
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 14.0),

          // Title & Description
          Text(
            title,
            style: typography.heading2xs.copyWith(color: colors.textPrimary),
          ),
          const SizedBox(height: 6.0),
          Text(
            description,
            style: typography.textSm.copyWith(color: colors.textSecondary),
          ),

          // Metadata: Fee, Duration, Channel in subtle container
          if (metaList.isNotEmpty) ...[
            const SizedBox(height: 16.0),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 10.0),
              decoration: BoxDecoration(
                color: colors.backgroundSubtle,
                borderRadius: meayar.shapes.small,
              ),
              child: Wrap(
                alignment: WrapAlignment.spaceBetween,
                spacing: 16.0,
                runSpacing: 8.0,
                children: metaList.map((meta) {
                  return Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(meta.icon, size: 16.0, color: colors.iconSecondary),
                      const SizedBox(width: 6.0),
                      Flexible(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              meta.label,
                              style: typography.text2xs.copyWith(color: colors.textTertiary),
                            ),
                            Text(
                              meta.value,
                              style: typography.textXsMedium.copyWith(color: colors.textPrimary),
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
                }).toList(),
              ),
            ),
          ],

          const SizedBox(height: 20.0),

          // Action Buttons: Primary Start + Secondary Details.
          // A Table gives the secondary button its own width, capped at half,
          // and still supports IntrinsicHeight (equal-height card grids).
          Table(
            columnWidths: {
              0: const FlexColumnWidth(),
              if (onViewDetails != null)
                1: const MinColumnWidth(IntrinsicColumnWidth(), FractionColumnWidth(0.5)),
            },
            defaultVerticalAlignment: TableCellVerticalAlignment.middle,
            children: [
              TableRow(
                children: [
                  MeayarButton(
                    text: effectiveStart,
                    onPressed: onStartService,
                    variant: MeayarButtonVariant.primary,
                    size: MeayarButtonSize.md,
                  ),
                  if (onViewDetails != null)
                    Padding(
                      padding: const EdgeInsetsDirectional.only(start: 10.0),
                      child: MeayarButton(
                        text: effectiveDetails,
                        onPressed: onViewDetails,
                        variant: MeayarButtonVariant.ghost,
                        size: MeayarButtonSize.md,
                      ),
                    ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
