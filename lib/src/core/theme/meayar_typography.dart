import 'package:material_ui/material_ui.dart';

/// MEAYAR Official Typography Foundation.
/// Powered by Qomra Arabic font family.
@immutable
class MeayarTypography {
  /// The package containing the bundled font assets.
  static const String package = 'meayar_flutter';

  /// Default font family identifier including package scope.
  static const String defaultFontFamily = 'packages/meayar_flutter/Qomra';

  const MeayarTypography({
    this.fontFamily = defaultFontFamily,
    TextStyle? headingXl,
    TextStyle? headingLg,
    TextStyle? headingMd,
    TextStyle? headingSm,
    TextStyle? headingXs,
    TextStyle? heading2xs,
    TextStyle? textXl,
    TextStyle? textLg,
    TextStyle? textLgMedium,
    TextStyle? textMd,
    TextStyle? textMdMedium,
    TextStyle? textMdBold,
    TextStyle? textSm,
    TextStyle? textSmMedium,
    TextStyle? textSmBold,
    TextStyle? textXs,
    TextStyle? textXsMedium,
    TextStyle? text2xs,
    TextStyle? text2xsMedium,
  })  : _headingXl = headingXl,
        _headingLg = headingLg,
        _headingMd = headingMd,
        _headingSm = headingSm,
        _headingXs = headingXs,
        _heading2xs = heading2xs,
        _textXl = textXl,
        _textLg = textLg,
        _textLgMedium = textLgMedium,
        _textMd = textMd,
        _textMdMedium = textMdMedium,
        _textMdBold = textMdBold,
        _textSm = textSm,
        _textSmMedium = textSmMedium,
        _textSmBold = textSmBold,
        _textXs = textXs,
        _textXsMedium = textXsMedium,
        _text2xs = text2xs,
        _text2xsMedium = text2xsMedium;

  static const List<String> _fallback = ['IBM Plex Sans Arabic'];

  static const TextStyle _defaultHeadingXl = TextStyle(
    fontFamily: defaultFontFamily,
    fontFamilyFallback: _fallback,
    fontWeight: FontWeight.w700, // Bold
    fontSize: 40.0,
    height: 48.0 / 40.0,
  );
  static const TextStyle _defaultHeadingLg = TextStyle(
    fontFamily: defaultFontFamily,
    fontFamilyFallback: _fallback,
    fontWeight: FontWeight.w700,
    fontSize: 36.0,
    height: 44.0 / 36.0,
  );
  static const TextStyle _defaultHeadingMd = TextStyle(
    fontFamily: defaultFontFamily,
    fontFamilyFallback: _fallback,
    fontWeight: FontWeight.w700,
    fontSize: 32.0,
    height: 40.0 / 32.0,
  );
  static const TextStyle _defaultHeadingSm = TextStyle(
    fontFamily: defaultFontFamily,
    fontFamilyFallback: _fallback,
    fontWeight: FontWeight.w600, // SemiBold
    fontSize: 28.0,
    height: 36.0 / 28.0,
  );
  static const TextStyle _defaultHeadingXs = TextStyle(
    fontFamily: defaultFontFamily,
    fontFamilyFallback: _fallback,
    fontWeight: FontWeight.w600,
    fontSize: 24.0,
    height: 32.0 / 24.0,
  );
  static const TextStyle _defaultHeading2xs = TextStyle(
    fontFamily: defaultFontFamily,
    fontFamilyFallback: _fallback,
    fontWeight: FontWeight.w500, // Medium
    fontSize: 20.0,
    height: 24.0 / 20.0,
  );
  static const TextStyle _defaultTextXl = TextStyle(
    fontFamily: defaultFontFamily,
    fontFamilyFallback: _fallback,
    fontWeight: FontWeight.w400, // Regular
    fontSize: 20.0,
    height: 28.0 / 20.0,
  );
  static const TextStyle _defaultTextLg = TextStyle(
    fontFamily: defaultFontFamily,
    fontFamilyFallback: _fallback,
    fontWeight: FontWeight.w400,
    fontSize: 18.0,
    height: 28.0 / 18.0,
  );
  static const TextStyle _defaultTextLgMedium = TextStyle(
    fontFamily: defaultFontFamily,
    fontFamilyFallback: _fallback,
    fontWeight: FontWeight.w500,
    fontSize: 18.0,
    height: 28.0 / 18.0,
  );
  static const TextStyle _defaultTextMd = TextStyle(
    fontFamily: defaultFontFamily,
    fontFamilyFallback: _fallback,
    fontWeight: FontWeight.w400,
    fontSize: 16.0,
    height: 24.0 / 16.0,
  );
  static const TextStyle _defaultTextMdMedium = TextStyle(
    fontFamily: defaultFontFamily,
    fontFamilyFallback: _fallback,
    fontWeight: FontWeight.w500,
    fontSize: 16.0,
    height: 24.0 / 16.0,
  );
  static const TextStyle _defaultTextMdBold = TextStyle(
    fontFamily: defaultFontFamily,
    fontFamilyFallback: _fallback,
    fontWeight: FontWeight.w700,
    fontSize: 16.0,
    height: 24.0 / 16.0,
  );
  static const TextStyle _defaultTextSm = TextStyle(
    fontFamily: defaultFontFamily,
    fontFamilyFallback: _fallback,
    fontWeight: FontWeight.w400,
    fontSize: 14.0,
    height: 20.0 / 14.0,
  );
  static const TextStyle _defaultTextSmMedium = TextStyle(
    fontFamily: defaultFontFamily,
    fontFamilyFallback: _fallback,
    fontWeight: FontWeight.w500,
    fontSize: 14.0,
    height: 20.0 / 14.0,
  );
  static const TextStyle _defaultTextSmBold = TextStyle(
    fontFamily: defaultFontFamily,
    fontFamilyFallback: _fallback,
    fontWeight: FontWeight.w700,
    fontSize: 14.0,
    height: 20.0 / 14.0,
  );
  static const TextStyle _defaultTextXs = TextStyle(
    fontFamily: defaultFontFamily,
    fontFamilyFallback: _fallback,
    fontWeight: FontWeight.w400,
    fontSize: 12.0,
    height: 18.0 / 12.0,
  );
  static const TextStyle _defaultTextXsMedium = TextStyle(
    fontFamily: defaultFontFamily,
    fontFamilyFallback: _fallback,
    fontWeight: FontWeight.w500,
    fontSize: 12.0,
    height: 18.0 / 12.0,
  );
  static const TextStyle _defaultText2xs = TextStyle(
    fontFamily: defaultFontFamily,
    fontFamilyFallback: _fallback,
    fontWeight: FontWeight.w400,
    fontSize: 10.0,
    height: 14.0 / 10.0,
  );
  static const TextStyle _defaultText2xsMedium = TextStyle(
    fontFamily: defaultFontFamily,
    fontFamilyFallback: _fallback,
    fontWeight: FontWeight.w500,
    fontSize: 10.0,
    height: 14.0 / 10.0,
  );

  /// Family of every style that is not passed explicitly.
  final String fontFamily;

  final TextStyle? _headingXl;
  final TextStyle? _headingLg;
  final TextStyle? _headingMd;
  final TextStyle? _headingSm;
  final TextStyle? _headingXs;
  final TextStyle? _heading2xs;
  final TextStyle? _textXl;
  final TextStyle? _textLg;
  final TextStyle? _textLgMedium;
  final TextStyle? _textMd;
  final TextStyle? _textMdMedium;
  final TextStyle? _textMdBold;
  final TextStyle? _textSm;
  final TextStyle? _textSmMedium;
  final TextStyle? _textSmBold;
  final TextStyle? _textXs;
  final TextStyle? _textXsMedium;
  final TextStyle? _text2xs;
  final TextStyle? _text2xsMedium;

  TextStyle get headingXl => _headingXl ?? _withFamily(_defaultHeadingXl);
  TextStyle get headingLg => _headingLg ?? _withFamily(_defaultHeadingLg);
  TextStyle get headingMd => _headingMd ?? _withFamily(_defaultHeadingMd);
  TextStyle get headingSm => _headingSm ?? _withFamily(_defaultHeadingSm);
  TextStyle get headingXs => _headingXs ?? _withFamily(_defaultHeadingXs);
  TextStyle get heading2xs => _heading2xs ?? _withFamily(_defaultHeading2xs);
  TextStyle get textXl => _textXl ?? _withFamily(_defaultTextXl);
  TextStyle get textLg => _textLg ?? _withFamily(_defaultTextLg);
  TextStyle get textLgMedium => _textLgMedium ?? _withFamily(_defaultTextLgMedium);
  TextStyle get textMd => _textMd ?? _withFamily(_defaultTextMd);
  TextStyle get textMdMedium => _textMdMedium ?? _withFamily(_defaultTextMdMedium);
  TextStyle get textMdBold => _textMdBold ?? _withFamily(_defaultTextMdBold);
  TextStyle get textSm => _textSm ?? _withFamily(_defaultTextSm);
  TextStyle get textSmMedium => _textSmMedium ?? _withFamily(_defaultTextSmMedium);
  TextStyle get textSmBold => _textSmBold ?? _withFamily(_defaultTextSmBold);
  TextStyle get textXs => _textXs ?? _withFamily(_defaultTextXs);
  TextStyle get textXsMedium => _textXsMedium ?? _withFamily(_defaultTextXsMedium);
  TextStyle get text2xs => _text2xs ?? _withFamily(_defaultText2xs);
  TextStyle get text2xsMedium => _text2xsMedium ?? _withFamily(_defaultText2xsMedium);

  TextStyle _withFamily(TextStyle style) =>
      fontFamily == defaultFontFamily ? style : style.copyWith(fontFamily: fontFamily);

  /// Returns a copy with the given values replaced. A new [fontFamily] applies
  /// to the styles that were never set explicitly.
  MeayarTypography copyWith({
    String? fontFamily,
    TextStyle? headingXl,
    TextStyle? headingLg,
    TextStyle? headingMd,
    TextStyle? headingSm,
    TextStyle? headingXs,
    TextStyle? heading2xs,
    TextStyle? textXl,
    TextStyle? textLg,
    TextStyle? textLgMedium,
    TextStyle? textMd,
    TextStyle? textMdMedium,
    TextStyle? textMdBold,
    TextStyle? textSm,
    TextStyle? textSmMedium,
    TextStyle? textSmBold,
    TextStyle? textXs,
    TextStyle? textXsMedium,
    TextStyle? text2xs,
    TextStyle? text2xsMedium,
  }) {
    return MeayarTypography(
      fontFamily: fontFamily ?? this.fontFamily,
      headingXl: headingXl ?? _headingXl,
      headingLg: headingLg ?? _headingLg,
      headingMd: headingMd ?? _headingMd,
      headingSm: headingSm ?? _headingSm,
      headingXs: headingXs ?? _headingXs,
      heading2xs: heading2xs ?? _heading2xs,
      textXl: textXl ?? _textXl,
      textLg: textLg ?? _textLg,
      textLgMedium: textLgMedium ?? _textLgMedium,
      textMd: textMd ?? _textMd,
      textMdMedium: textMdMedium ?? _textMdMedium,
      textMdBold: textMdBold ?? _textMdBold,
      textSm: textSm ?? _textSm,
      textSmMedium: textSmMedium ?? _textSmMedium,
      textSmBold: textSmBold ?? _textSmBold,
      textXs: textXs ?? _textXs,
      textXsMedium: textXsMedium ?? _textXsMedium,
      text2xs: text2xs ?? _text2xs,
      text2xsMedium: text2xsMedium ?? _text2xsMedium,
    );
  }

  /// Apply a color to all typography tokens
  MeayarTypography applyColor(Color color) {
    return MeayarTypography(
      fontFamily: fontFamily,
      headingXl: headingXl.copyWith(color: color),
      headingLg: headingLg.copyWith(color: color),
      headingMd: headingMd.copyWith(color: color),
      headingSm: headingSm.copyWith(color: color),
      headingXs: headingXs.copyWith(color: color),
      heading2xs: heading2xs.copyWith(color: color),
      textXl: textXl.copyWith(color: color),
      textLg: textLg.copyWith(color: color),
      textLgMedium: textLgMedium.copyWith(color: color),
      textMd: textMd.copyWith(color: color),
      textMdMedium: textMdMedium.copyWith(color: color),
      textMdBold: textMdBold.copyWith(color: color),
      textSm: textSm.copyWith(color: color),
      textSmMedium: textSmMedium.copyWith(color: color),
      textSmBold: textSmBold.copyWith(color: color),
      textXs: textXs.copyWith(color: color),
      textXsMedium: textXsMedium.copyWith(color: color),
      text2xs: text2xs.copyWith(color: color),
      text2xsMedium: text2xsMedium.copyWith(color: color),
    );
  }

  /// Maps Syrian typography to standard Material 3 TextTheme
  TextTheme toMaterialTextTheme({Color? color}) {
    final base = color != null ? applyColor(color) : this;
    return TextTheme(
      displayLarge: base.headingXl,
      displayMedium: base.headingLg,
      displaySmall: base.headingMd,
      headlineLarge: base.headingSm,
      headlineMedium: base.headingXs,
      headlineSmall: base.heading2xs,
      titleLarge: base.textXl,
      titleMedium: base.textLgMedium,
      titleSmall: base.textMdMedium,
      bodyLarge: base.textMd,
      bodyMedium: base.textSm,
      bodySmall: base.textXs,
      labelLarge: base.textSmMedium,
      labelMedium: base.textXsMedium,
      labelSmall: base.text2xs,
    );
  }

  MeayarTypography lerp(MeayarTypography? other, double t) {
    if (other == null) return this;
    return MeayarTypography(
      fontFamily: t < 0.5 ? fontFamily : other.fontFamily,
      headingXl: TextStyle.lerp(headingXl, other.headingXl, t)!,
      headingLg: TextStyle.lerp(headingLg, other.headingLg, t)!,
      headingMd: TextStyle.lerp(headingMd, other.headingMd, t)!,
      headingSm: TextStyle.lerp(headingSm, other.headingSm, t)!,
      headingXs: TextStyle.lerp(headingXs, other.headingXs, t)!,
      heading2xs: TextStyle.lerp(heading2xs, other.heading2xs, t)!,
      textXl: TextStyle.lerp(textXl, other.textXl, t)!,
      textLg: TextStyle.lerp(textLg, other.textLg, t)!,
      textLgMedium: TextStyle.lerp(textLgMedium, other.textLgMedium, t)!,
      textMd: TextStyle.lerp(textMd, other.textMd, t)!,
      textMdMedium: TextStyle.lerp(textMdMedium, other.textMdMedium, t)!,
      textMdBold: TextStyle.lerp(textMdBold, other.textMdBold, t)!,
      textSm: TextStyle.lerp(textSm, other.textSm, t)!,
      textSmMedium: TextStyle.lerp(textSmMedium, other.textSmMedium, t)!,
      textSmBold: TextStyle.lerp(textSmBold, other.textSmBold, t)!,
      textXs: TextStyle.lerp(textXs, other.textXs, t)!,
      textXsMedium: TextStyle.lerp(textXsMedium, other.textXsMedium, t)!,
      text2xs: TextStyle.lerp(text2xs, other.text2xs, t)!,
      text2xsMedium: TextStyle.lerp(text2xsMedium, other.text2xsMedium, t)!,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is MeayarTypography &&
        other.fontFamily == fontFamily &&
        other.headingXl == headingXl &&
        other.headingLg == headingLg &&
        other.headingMd == headingMd &&
        other.headingSm == headingSm &&
        other.headingXs == headingXs &&
        other.heading2xs == heading2xs &&
        other.textXl == textXl &&
        other.textLg == textLg &&
        other.textLgMedium == textLgMedium &&
        other.textMd == textMd &&
        other.textMdMedium == textMdMedium &&
        other.textMdBold == textMdBold &&
        other.textSm == textSm &&
        other.textSmMedium == textSmMedium &&
        other.textSmBold == textSmBold &&
        other.textXs == textXs &&
        other.textXsMedium == textXsMedium &&
        other.text2xs == text2xs &&
        other.text2xsMedium == text2xsMedium;
  }

  @override
  int get hashCode => Object.hashAll([
        fontFamily,
        headingXl,
        headingLg,
        headingMd,
        headingSm,
        headingXs,
        heading2xs,
        textXl,
        textLg,
        textLgMedium,
        textMd,
        textMdMedium,
        textMdBold,
        textSm,
        textSmMedium,
        textSmBold,
        textXs,
        textXsMedium,
        text2xs,
        text2xsMedium,
      ]);
}
