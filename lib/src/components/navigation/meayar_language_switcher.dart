import 'package:material_ui/material_ui.dart';
import '../../core/icons/meayar_icons.dart';
import '../../core/localization/meayar_localizations.dart';
import '../../core/theme/meayar_colors.dart';
import '../../core/theme/meayar_theme.dart';
import '../../core/widgets/meayar_focus_ring.dart';
import '../../core/widgets/meayar_tap_target.dart';

/// A language offered by [MeayarLanguageSwitcher].
class MeayarLanguage {
  const MeayarLanguage({required this.code, required this.label, this.icon});

  /// Language code, for example `ar` or `en`.
  final String code;

  /// Name in its own language and script.
  final String label;

  /// For example a flag.
  final Widget? icon;
}

/// Look of the [MeayarLanguageSwitcher] button: bordered, borderless, or for a
/// brand-coloured header bar.
enum MeayarLanguageSwitcherVariant { outline, ghost, brand }

/// Official MEAYAR language menu. Each language is written in its own script,
/// so people find theirs even when they cannot read the current page.
///
/// The app applies the chosen locale in [onChanged].
class MeayarLanguageSwitcher extends StatelessWidget {
  const MeayarLanguageSwitcher({
    super.key,
    required this.value,
    required this.onChanged,
    this.languages = const [
      MeayarLanguage(code: 'ar', label: 'العربية'),
      MeayarLanguage(code: 'en', label: 'English'),
    ],
    this.variant = MeayarLanguageSwitcherVariant.outline,
    this.iconOnly = false,
  });

  /// Code of the current language.
  final String value;
  final ValueChanged<String> onChanged;
  final List<MeayarLanguage> languages;
  final MeayarLanguageSwitcherVariant variant;

  /// Shows only the icon; screen readers still hear the current language.
  final bool iconOnly;

  MeayarLanguage get _current =>
      languages.firstWhere((l) => l.code == value, orElse: () => languages.first);

  // Spoken with the language's own voice.
  static Widget _name(MeayarLanguage language, TextStyle style) => Text.rich(
        TextSpan(text: language.label, locale: Locale(language.code)),
        style: style,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      );

  @override
  Widget build(BuildContext context) {
    final meayar = context.meayar;
    final colors = meayar.colors;
    final brand = variant == MeayarLanguageSwitcherVariant.brand;
    final outline = variant == MeayarLanguageSwitcherVariant.outline;
    final foreground = brand ? MeayarPrimitives.white : colors.textPrimary;
    const radius = BorderRadius.all(Radius.circular(4.0));
    final current = _current;

    return MeayarHitSlop(
      child: MeayarTapTarget(
        child: MergeSemantics(
          child: Semantics(
            button: true,
            label: iconOnly
                ? '${MeayarLocalizations.of(context).languageLabel}: ${current.label}'
                : null,
            child: MeayarFocusRing(
              borderRadius: radius,
              child: Material(
                color: brand
                    ? MeayarPrimitives.syrianGreen400
                    : outline
                        ? colors.backgroundSurface
                        : Colors.transparent,
                shape: RoundedRectangleBorder(
                  borderRadius: radius,
                  side: outline ? BorderSide(color: colors.borderDefault) : BorderSide.none,
                ),
                child: InkWell(
                  onTap: () => _showLanguages(context),
                  borderRadius: radius,
                  hoverColor: brand ? MeayarPrimitives.syrianGreen300 : colors.backgroundMuted,
                  child: ConstrainedBox(
                    constraints: BoxConstraints(minHeight: 40.0, minWidth: iconOnly ? 40.0 : 0.0),
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: iconOnly ? 0.0 : 12.0),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        spacing: 8.0,
                        children: [
                          IconTheme(
                            data: IconThemeData(color: foreground, size: 18.0),
                            child: current.icon ?? const Icon(MeayarIcons.language),
                          ),
                          if (!iconOnly) ...[
                            Flexible(
                              child: _name(
                                current,
                                meayar.typography.textSmMedium.copyWith(color: foreground),
                              ),
                            ),
                            Icon(MeayarIcons.chevronDown, size: 16.0, color: foreground),
                          ],
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _showLanguages(BuildContext context) async {
    final button = context.findRenderObject()! as RenderBox;
    final overlay = Overlay.of(context).context.findRenderObject()! as RenderBox;
    final origin = button.localToGlobal(Offset.zero, ancestor: overlay);
    final meayar = context.meayar;
    final colors = meayar.colors;
    final current = _current;

    final selected = await showMenu<String>(
      context: context,
      position: RelativeRect.fromRect(
        (origin + Offset(0, button.size.height + 6.0)) & button.size,
        Offset.zero & overlay.size,
      ),
      semanticLabel: MeayarLocalizations.of(context).languageLabel,
      color: colors.backgroundSurface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8.0),
        side: BorderSide(color: colors.borderSubtle),
      ),
      elevation: 4.0,
      constraints: const BoxConstraints(minWidth: 180.0),
      items: [
        for (final language in languages)
          PopupMenuItem<String>(
            value: language.code,
            height: 48.0,
            padding: EdgeInsets.zero,
            child: MeayarFocusRing(
              fromAncestor: true,
              inset: true,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 12.0),
                child: Semantics(
                  selected: language.code == current.code,
                  child: Row(
                    spacing: 10.0,
                    children: [
                      if (language.icon != null) language.icon!,
                      Expanded(
                        child: _name(
                          language,
                          (language.code == current.code
                                  ? meayar.typography.textSmMedium
                                  : meayar.typography.textSm)
                              .copyWith(color: colors.textPrimary),
                        ),
                      ),
                      if (language.code == current.code)
                        Icon(MeayarIcons.check, size: 18.0, color: colors.iconBrand),
                    ],
                  ),
                ),
              ),
            ),
          ),
      ],
    );

    if (selected != null && selected != current.code) onChanged(selected);
  }
}
