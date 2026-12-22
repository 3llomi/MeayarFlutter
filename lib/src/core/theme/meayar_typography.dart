import 'package:material_ui/material_ui.dart';

/// The modes of the official `Typography` tokens. Headings and `textXl` are
/// larger on [tablet] and [desktop]; the other styles are the same in all three.
enum MeayarTypographyScale { mobile, tablet, desktop }

typedef _Sizes = ({(double, double) tablet, (double, double) desktop});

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
    this.scale = MeayarTypographyScale.mobile,
    TextStyle? headingXl,
    TextStyle? headingXlRegular,
    TextStyle? headingXlMedium,
    TextStyle? headingLg,
    TextStyle? headingLgRegular,
    TextStyle? headingLgMedium,
    TextStyle? headingMd,
    TextStyle? headingMdRegular,
    TextStyle? headingMdMedium,
    TextStyle? headingSm,
    TextStyle? headingSmRegular,
    TextStyle? headingSmMedium,
    TextStyle? headingXs,
    TextStyle? headingXsRegular,
    TextStyle? headingXsMedium,
    TextStyle? heading2xs,
    TextStyle? heading2xsRegular,
    TextStyle? heading2xsBold,
    TextStyle? textXl,
    TextStyle? textXlMedium,
    TextStyle? textXlBold,
    TextStyle? textLg,
    TextStyle? textLgBold,
    TextStyle? textLgMedium,
    TextStyle? textMd,
    TextStyle? textMdMedium,
    TextStyle? textMdBold,
    TextStyle? textSm,
    TextStyle? textSmMedium,
    TextStyle? textSmBold,
    TextStyle? textXs,
    TextStyle? textXsBold,
    TextStyle? textXsMedium,
    TextStyle? text2xs,
    TextStyle? text2xsBold,
    TextStyle? text2xsMedium,
  })  : _headingXl = headingXl,
        _headingXlRegular = headingXlRegular,
        _headingXlMedium = headingXlMedium,
        _headingLg = headingLg,
        _headingLgRegular = headingLgRegular,
        _headingLgMedium = headingLgMedium,
        _headingMd = headingMd,
        _headingMdRegular = headingMdRegular,
        _headingMdMedium = headingMdMedium,
        _headingSm = headingSm,
        _headingSmRegular = headingSmRegular,
        _headingSmMedium = headingSmMedium,
        _headingXs = headingXs,
        _headingXsRegular = headingXsRegular,
        _headingXsMedium = headingXsMedium,
        _heading2xs = heading2xs,
        _heading2xsRegular = heading2xsRegular,
        _heading2xsBold = heading2xsBold,
        _textXl = textXl,
        _textXlMedium = textXlMedium,
        _textXlBold = textXlBold,
        _textLg = textLg,
        _textLgBold = textLgBold,
        _textLgMedium = textLgMedium,
        _textMd = textMd,
        _textMdMedium = textMdMedium,
        _textMdBold = textMdBold,
        _textSm = textSm,
        _textSmMedium = textSmMedium,
        _textSmBold = textSmBold,
        _textXs = textXs,
        _textXsBold = textXsBold,
        _textXsMedium = textXsMedium,
        _text2xs = text2xs,
        _text2xsBold = text2xsBold,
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

  static const TextStyle _defaultHeadingXlRegular = TextStyle(
    fontFamily: defaultFontFamily,
    fontFamilyFallback: _fallback,
    fontWeight: FontWeight.w400, // Bold
    fontSize: 40.0,
    height: 48.0 / 40.0,
  );
  static const TextStyle _defaultHeadingXlMedium = TextStyle(
    fontFamily: defaultFontFamily,
    fontFamilyFallback: _fallback,
    fontWeight: FontWeight.w500, // Bold
    fontSize: 40.0,
    height: 48.0 / 40.0,
  );
  static const TextStyle _defaultHeadingLgRegular = TextStyle(
    fontFamily: defaultFontFamily,
    fontFamilyFallback: _fallback,
    fontWeight: FontWeight.w400,
    fontSize: 36.0,
    height: 44.0 / 36.0,
  );
  static const TextStyle _defaultHeadingLgMedium = TextStyle(
    fontFamily: defaultFontFamily,
    fontFamilyFallback: _fallback,
    fontWeight: FontWeight.w500,
    fontSize: 36.0,
    height: 44.0 / 36.0,
  );
  static const TextStyle _defaultHeadingMdRegular = TextStyle(
    fontFamily: defaultFontFamily,
    fontFamilyFallback: _fallback,
    fontWeight: FontWeight.w400,
    fontSize: 32.0,
    height: 40.0 / 32.0,
  );
  static const TextStyle _defaultHeadingMdMedium = TextStyle(
    fontFamily: defaultFontFamily,
    fontFamilyFallback: _fallback,
    fontWeight: FontWeight.w500,
    fontSize: 32.0,
    height: 40.0 / 32.0,
  );
  static const TextStyle _defaultHeadingSmRegular = TextStyle(
    fontFamily: defaultFontFamily,
    fontFamilyFallback: _fallback,
    fontWeight: FontWeight.w400, // SemiBold
    fontSize: 28.0,
    height: 36.0 / 28.0,
  );
  static const TextStyle _defaultHeadingSmMedium = TextStyle(
    fontFamily: defaultFontFamily,
    fontFamilyFallback: _fallback,
    fontWeight: FontWeight.w500, // SemiBold
    fontSize: 28.0,
    height: 36.0 / 28.0,
  );
  static const TextStyle _defaultHeadingXsRegular = TextStyle(
    fontFamily: defaultFontFamily,
    fontFamilyFallback: _fallback,
    fontWeight: FontWeight.w400,
    fontSize: 24.0,
    height: 32.0 / 24.0,
  );
  static const TextStyle _defaultHeadingXsMedium = TextStyle(
    fontFamily: defaultFontFamily,
    fontFamilyFallback: _fallback,
    fontWeight: FontWeight.w500,
    fontSize: 24.0,
    height: 32.0 / 24.0,
  );
  static const TextStyle _defaultHeading2xsRegular = TextStyle(
    fontFamily: defaultFontFamily,
    fontFamilyFallback: _fallback,
    fontWeight: FontWeight.w400, // Medium
    fontSize: 20.0,
    height: 24.0 / 20.0,
  );
  static const TextStyle _defaultHeading2xsBold = TextStyle(
    fontFamily: defaultFontFamily,
    fontFamilyFallback: _fallback,
    fontWeight: FontWeight.w700, // Medium
    fontSize: 20.0,
    height: 24.0 / 20.0,
  );
  static const TextStyle _defaultTextXlMedium = TextStyle(
    fontFamily: defaultFontFamily,
    fontFamilyFallback: _fallback,
    fontWeight: FontWeight.w500, // Regular
    fontSize: 20.0,
    height: 28.0 / 20.0,
  );
  static const TextStyle _defaultTextXlBold = TextStyle(
    fontFamily: defaultFontFamily,
    fontFamilyFallback: _fallback,
    fontWeight: FontWeight.w700, // Regular
    fontSize: 20.0,
    height: 28.0 / 20.0,
  );
  static const TextStyle _defaultTextLgBold = TextStyle(
    fontFamily: defaultFontFamily,
    fontFamilyFallback: _fallback,
    fontWeight: FontWeight.w700,
    fontSize: 18.0,
    height: 28.0 / 18.0,
  );
  static const TextStyle _defaultTextXsBold = TextStyle(
    fontFamily: defaultFontFamily,
    fontFamilyFallback: _fallback,
    fontWeight: FontWeight.w700,
    fontSize: 12.0,
    height: 18.0 / 12.0,
  );
  static const TextStyle _defaultText2xsBold = TextStyle(
    fontFamily: defaultFontFamily,
    fontFamilyFallback: _fallback,
    fontWeight: FontWeight.w700,
    fontSize: 10.0,
    height: 14.0 / 10.0,
  );

  // Font size and line height; mobile is the value of the style itself.
  static const _Sizes _sizeHeadingXl = (tablet: (60, 72), desktop: (86, 104));
  static const _Sizes _sizeHeadingLg = (tablet: (50, 60), desktop: (72, 88));
  static const _Sizes _sizeHeadingMd = (tablet: (44, 52), desktop: (60, 72));
  static const _Sizes _sizeHeadingSm = (tablet: (40, 48), desktop: (50, 60));
  static const _Sizes _sizeHeadingXs = (tablet: (32, 40), desktop: (40, 48));
  static const _Sizes _sizeHeading2xs = (tablet: (28, 36), desktop: (32, 40));
  static const _Sizes _sizeTextXl = (tablet: (20, 28), desktop: (24, 30));

  /// Family of every style that is not passed explicitly.
  final String fontFamily;

  /// Size mode of every style that is not passed explicitly.
  final MeayarTypographyScale scale;

  final TextStyle? _headingXl;
  final TextStyle? _headingXlRegular;
  final TextStyle? _headingXlMedium;
  final TextStyle? _headingLg;
  final TextStyle? _headingLgRegular;
  final TextStyle? _headingLgMedium;
  final TextStyle? _headingMd;
  final TextStyle? _headingMdRegular;
  final TextStyle? _headingMdMedium;
  final TextStyle? _headingSm;
  final TextStyle? _headingSmRegular;
  final TextStyle? _headingSmMedium;
  final TextStyle? _headingXs;
  final TextStyle? _headingXsRegular;
  final TextStyle? _headingXsMedium;
  final TextStyle? _heading2xs;
  final TextStyle? _heading2xsRegular;
  final TextStyle? _heading2xsBold;
  final TextStyle? _textXl;
  final TextStyle? _textXlMedium;
  final TextStyle? _textXlBold;
  final TextStyle? _textLg;
  final TextStyle? _textLgBold;
  final TextStyle? _textLgMedium;
  final TextStyle? _textMd;
  final TextStyle? _textMdMedium;
  final TextStyle? _textMdBold;
  final TextStyle? _textSm;
  final TextStyle? _textSmMedium;
  final TextStyle? _textSmBold;
  final TextStyle? _textXs;
  final TextStyle? _textXsBold;
  final TextStyle? _textXsMedium;
  final TextStyle? _text2xs;
  final TextStyle? _text2xsBold;
  final TextStyle? _text2xsMedium;

  TextStyle get headingXl => _headingXl ?? _resolve(_defaultHeadingXl, _sizeHeadingXl);
  TextStyle get headingXlRegular => _headingXlRegular ?? _resolve(_defaultHeadingXlRegular, _sizeHeadingXl);
  TextStyle get headingXlMedium => _headingXlMedium ?? _resolve(_defaultHeadingXlMedium, _sizeHeadingXl);
  TextStyle get headingLg => _headingLg ?? _resolve(_defaultHeadingLg, _sizeHeadingLg);
  TextStyle get headingLgRegular => _headingLgRegular ?? _resolve(_defaultHeadingLgRegular, _sizeHeadingLg);
  TextStyle get headingLgMedium => _headingLgMedium ?? _resolve(_defaultHeadingLgMedium, _sizeHeadingLg);
  TextStyle get headingMd => _headingMd ?? _resolve(_defaultHeadingMd, _sizeHeadingMd);
  TextStyle get headingMdRegular => _headingMdRegular ?? _resolve(_defaultHeadingMdRegular, _sizeHeadingMd);
  TextStyle get headingMdMedium => _headingMdMedium ?? _resolve(_defaultHeadingMdMedium, _sizeHeadingMd);
  TextStyle get headingSm => _headingSm ?? _resolve(_defaultHeadingSm, _sizeHeadingSm);
  TextStyle get headingSmRegular => _headingSmRegular ?? _resolve(_defaultHeadingSmRegular, _sizeHeadingSm);
  TextStyle get headingSmMedium => _headingSmMedium ?? _resolve(_defaultHeadingSmMedium, _sizeHeadingSm);
  TextStyle get headingXs => _headingXs ?? _resolve(_defaultHeadingXs, _sizeHeadingXs);
  TextStyle get headingXsRegular => _headingXsRegular ?? _resolve(_defaultHeadingXsRegular, _sizeHeadingXs);
  TextStyle get headingXsMedium => _headingXsMedium ?? _resolve(_defaultHeadingXsMedium, _sizeHeadingXs);
  TextStyle get heading2xs => _heading2xs ?? _resolve(_defaultHeading2xs, _sizeHeading2xs);
  TextStyle get heading2xsRegular => _heading2xsRegular ?? _resolve(_defaultHeading2xsRegular, _sizeHeading2xs);
  TextStyle get heading2xsBold => _heading2xsBold ?? _resolve(_defaultHeading2xsBold, _sizeHeading2xs);
  TextStyle get textXl => _textXl ?? _resolve(_defaultTextXl, _sizeTextXl);
  TextStyle get textXlMedium => _textXlMedium ?? _resolve(_defaultTextXlMedium, _sizeTextXl);
  TextStyle get textXlBold => _textXlBold ?? _resolve(_defaultTextXlBold, _sizeTextXl);
  TextStyle get textLg => _textLg ?? _resolve(_defaultTextLg);
  TextStyle get textLgBold => _textLgBold ?? _resolve(_defaultTextLgBold);
  TextStyle get textLgMedium => _textLgMedium ?? _resolve(_defaultTextLgMedium);
  TextStyle get textMd => _textMd ?? _resolve(_defaultTextMd);
  TextStyle get textMdMedium => _textMdMedium ?? _resolve(_defaultTextMdMedium);
  TextStyle get textMdBold => _textMdBold ?? _resolve(_defaultTextMdBold);
  TextStyle get textSm => _textSm ?? _resolve(_defaultTextSm);
  TextStyle get textSmMedium => _textSmMedium ?? _resolve(_defaultTextSmMedium);
  TextStyle get textSmBold => _textSmBold ?? _resolve(_defaultTextSmBold);
  TextStyle get textXs => _textXs ?? _resolve(_defaultTextXs);
  TextStyle get textXsBold => _textXsBold ?? _resolve(_defaultTextXsBold);
  TextStyle get textXsMedium => _textXsMedium ?? _resolve(_defaultTextXsMedium);
  TextStyle get text2xs => _text2xs ?? _resolve(_defaultText2xs);
  TextStyle get text2xsBold => _text2xsBold ?? _resolve(_defaultText2xsBold);
  TextStyle get text2xsMedium => _text2xsMedium ?? _resolve(_defaultText2xsMedium);

  TextStyle _resolve(TextStyle style, [_Sizes? sizes]) {
    final size = switch (scale) {
      MeayarTypographyScale.mobile => null,
      MeayarTypographyScale.tablet => sizes?.tablet,
      MeayarTypographyScale.desktop => sizes?.desktop,
    };
    if (size == null && fontFamily == defaultFontFamily) return style;
    return style.copyWith(
      fontFamily: fontFamily,
      fontSize: size?.$1,
      height: size == null ? null : size.$2 / size.$1,
    );
  }

  /// Returns a copy with the given values replaced. A new [fontFamily] or
  /// [scale] applies to the styles that were never set explicitly.
  MeayarTypography copyWith({
    String? fontFamily,
    MeayarTypographyScale? scale,
    TextStyle? headingXl,
    TextStyle? headingXlRegular,
    TextStyle? headingXlMedium,
    TextStyle? headingLg,
    TextStyle? headingLgRegular,
    TextStyle? headingLgMedium,
    TextStyle? headingMd,
    TextStyle? headingMdRegular,
    TextStyle? headingMdMedium,
    TextStyle? headingSm,
    TextStyle? headingSmRegular,
    TextStyle? headingSmMedium,
    TextStyle? headingXs,
    TextStyle? headingXsRegular,
    TextStyle? headingXsMedium,
    TextStyle? heading2xs,
    TextStyle? heading2xsRegular,
    TextStyle? heading2xsBold,
    TextStyle? textXl,
    TextStyle? textXlMedium,
    TextStyle? textXlBold,
    TextStyle? textLg,
    TextStyle? textLgBold,
    TextStyle? textLgMedium,
    TextStyle? textMd,
    TextStyle? textMdMedium,
    TextStyle? textMdBold,
    TextStyle? textSm,
    TextStyle? textSmMedium,
    TextStyle? textSmBold,
    TextStyle? textXs,
    TextStyle? textXsBold,
    TextStyle? textXsMedium,
    TextStyle? text2xs,
    TextStyle? text2xsBold,
    TextStyle? text2xsMedium,
  }) {
    return MeayarTypography(
      fontFamily: fontFamily ?? this.fontFamily,
      scale: scale ?? this.scale,
      headingXl: headingXl ?? _headingXl,
      headingXlRegular: headingXlRegular ?? _headingXlRegular,
      headingXlMedium: headingXlMedium ?? _headingXlMedium,
      headingLg: headingLg ?? _headingLg,
      headingLgRegular: headingLgRegular ?? _headingLgRegular,
      headingLgMedium: headingLgMedium ?? _headingLgMedium,
      headingMd: headingMd ?? _headingMd,
      headingMdRegular: headingMdRegular ?? _headingMdRegular,
      headingMdMedium: headingMdMedium ?? _headingMdMedium,
      headingSm: headingSm ?? _headingSm,
      headingSmRegular: headingSmRegular ?? _headingSmRegular,
      headingSmMedium: headingSmMedium ?? _headingSmMedium,
      headingXs: headingXs ?? _headingXs,
      headingXsRegular: headingXsRegular ?? _headingXsRegular,
      headingXsMedium: headingXsMedium ?? _headingXsMedium,
      heading2xs: heading2xs ?? _heading2xs,
      heading2xsRegular: heading2xsRegular ?? _heading2xsRegular,
      heading2xsBold: heading2xsBold ?? _heading2xsBold,
      textXl: textXl ?? _textXl,
      textXlMedium: textXlMedium ?? _textXlMedium,
      textXlBold: textXlBold ?? _textXlBold,
      textLg: textLg ?? _textLg,
      textLgBold: textLgBold ?? _textLgBold,
      textLgMedium: textLgMedium ?? _textLgMedium,
      textMd: textMd ?? _textMd,
      textMdMedium: textMdMedium ?? _textMdMedium,
      textMdBold: textMdBold ?? _textMdBold,
      textSm: textSm ?? _textSm,
      textSmMedium: textSmMedium ?? _textSmMedium,
      textSmBold: textSmBold ?? _textSmBold,
      textXs: textXs ?? _textXs,
      textXsBold: textXsBold ?? _textXsBold,
      textXsMedium: textXsMedium ?? _textXsMedium,
      text2xs: text2xs ?? _text2xs,
      text2xsBold: text2xsBold ?? _text2xsBold,
      text2xsMedium: text2xsMedium ?? _text2xsMedium,
    );
  }

  /// Apply a color to all typography tokens
  MeayarTypography applyColor(Color color) {
    return MeayarTypography(
      fontFamily: fontFamily,
      scale: scale,
      headingXl: headingXl.copyWith(color: color),
      headingXlRegular: headingXlRegular.copyWith(color: color),
      headingXlMedium: headingXlMedium.copyWith(color: color),
      headingLg: headingLg.copyWith(color: color),
      headingLgRegular: headingLgRegular.copyWith(color: color),
      headingLgMedium: headingLgMedium.copyWith(color: color),
      headingMd: headingMd.copyWith(color: color),
      headingMdRegular: headingMdRegular.copyWith(color: color),
      headingMdMedium: headingMdMedium.copyWith(color: color),
      headingSm: headingSm.copyWith(color: color),
      headingSmRegular: headingSmRegular.copyWith(color: color),
      headingSmMedium: headingSmMedium.copyWith(color: color),
      headingXs: headingXs.copyWith(color: color),
      headingXsRegular: headingXsRegular.copyWith(color: color),
      headingXsMedium: headingXsMedium.copyWith(color: color),
      heading2xs: heading2xs.copyWith(color: color),
      heading2xsRegular: heading2xsRegular.copyWith(color: color),
      heading2xsBold: heading2xsBold.copyWith(color: color),
      textXl: textXl.copyWith(color: color),
      textXlMedium: textXlMedium.copyWith(color: color),
      textXlBold: textXlBold.copyWith(color: color),
      textLg: textLg.copyWith(color: color),
      textLgBold: textLgBold.copyWith(color: color),
      textLgMedium: textLgMedium.copyWith(color: color),
      textMd: textMd.copyWith(color: color),
      textMdMedium: textMdMedium.copyWith(color: color),
      textMdBold: textMdBold.copyWith(color: color),
      textSm: textSm.copyWith(color: color),
      textSmMedium: textSmMedium.copyWith(color: color),
      textSmBold: textSmBold.copyWith(color: color),
      textXs: textXs.copyWith(color: color),
      textXsBold: textXsBold.copyWith(color: color),
      textXsMedium: textXsMedium.copyWith(color: color),
      text2xs: text2xs.copyWith(color: color),
      text2xsBold: text2xsBold.copyWith(color: color),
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
      scale: t < 0.5 ? scale : other.scale,
      headingXl: TextStyle.lerp(headingXl, other.headingXl, t)!,
      headingXlRegular: TextStyle.lerp(headingXlRegular, other.headingXlRegular, t)!,
      headingXlMedium: TextStyle.lerp(headingXlMedium, other.headingXlMedium, t)!,
      headingLg: TextStyle.lerp(headingLg, other.headingLg, t)!,
      headingLgRegular: TextStyle.lerp(headingLgRegular, other.headingLgRegular, t)!,
      headingLgMedium: TextStyle.lerp(headingLgMedium, other.headingLgMedium, t)!,
      headingMd: TextStyle.lerp(headingMd, other.headingMd, t)!,
      headingMdRegular: TextStyle.lerp(headingMdRegular, other.headingMdRegular, t)!,
      headingMdMedium: TextStyle.lerp(headingMdMedium, other.headingMdMedium, t)!,
      headingSm: TextStyle.lerp(headingSm, other.headingSm, t)!,
      headingSmRegular: TextStyle.lerp(headingSmRegular, other.headingSmRegular, t)!,
      headingSmMedium: TextStyle.lerp(headingSmMedium, other.headingSmMedium, t)!,
      headingXs: TextStyle.lerp(headingXs, other.headingXs, t)!,
      headingXsRegular: TextStyle.lerp(headingXsRegular, other.headingXsRegular, t)!,
      headingXsMedium: TextStyle.lerp(headingXsMedium, other.headingXsMedium, t)!,
      heading2xs: TextStyle.lerp(heading2xs, other.heading2xs, t)!,
      heading2xsRegular: TextStyle.lerp(heading2xsRegular, other.heading2xsRegular, t)!,
      heading2xsBold: TextStyle.lerp(heading2xsBold, other.heading2xsBold, t)!,
      textXl: TextStyle.lerp(textXl, other.textXl, t)!,
      textXlMedium: TextStyle.lerp(textXlMedium, other.textXlMedium, t)!,
      textXlBold: TextStyle.lerp(textXlBold, other.textXlBold, t)!,
      textLg: TextStyle.lerp(textLg, other.textLg, t)!,
      textLgBold: TextStyle.lerp(textLgBold, other.textLgBold, t)!,
      textLgMedium: TextStyle.lerp(textLgMedium, other.textLgMedium, t)!,
      textMd: TextStyle.lerp(textMd, other.textMd, t)!,
      textMdMedium: TextStyle.lerp(textMdMedium, other.textMdMedium, t)!,
      textMdBold: TextStyle.lerp(textMdBold, other.textMdBold, t)!,
      textSm: TextStyle.lerp(textSm, other.textSm, t)!,
      textSmMedium: TextStyle.lerp(textSmMedium, other.textSmMedium, t)!,
      textSmBold: TextStyle.lerp(textSmBold, other.textSmBold, t)!,
      textXs: TextStyle.lerp(textXs, other.textXs, t)!,
      textXsBold: TextStyle.lerp(textXsBold, other.textXsBold, t)!,
      textXsMedium: TextStyle.lerp(textXsMedium, other.textXsMedium, t)!,
      text2xs: TextStyle.lerp(text2xs, other.text2xs, t)!,
      text2xsBold: TextStyle.lerp(text2xsBold, other.text2xsBold, t)!,
      text2xsMedium: TextStyle.lerp(text2xsMedium, other.text2xsMedium, t)!,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is MeayarTypography &&
        other.fontFamily == fontFamily &&
        other.scale == scale &&
        other.headingXl == headingXl &&
        other.headingXlRegular == headingXlRegular &&
        other.headingXlMedium == headingXlMedium &&
        other.headingLg == headingLg &&
        other.headingLgRegular == headingLgRegular &&
        other.headingLgMedium == headingLgMedium &&
        other.headingMd == headingMd &&
        other.headingMdRegular == headingMdRegular &&
        other.headingMdMedium == headingMdMedium &&
        other.headingSm == headingSm &&
        other.headingSmRegular == headingSmRegular &&
        other.headingSmMedium == headingSmMedium &&
        other.headingXs == headingXs &&
        other.headingXsRegular == headingXsRegular &&
        other.headingXsMedium == headingXsMedium &&
        other.heading2xs == heading2xs &&
        other.heading2xsRegular == heading2xsRegular &&
        other.heading2xsBold == heading2xsBold &&
        other.textXl == textXl &&
        other.textXlMedium == textXlMedium &&
        other.textXlBold == textXlBold &&
        other.textLg == textLg &&
        other.textLgBold == textLgBold &&
        other.textLgMedium == textLgMedium &&
        other.textMd == textMd &&
        other.textMdMedium == textMdMedium &&
        other.textMdBold == textMdBold &&
        other.textSm == textSm &&
        other.textSmMedium == textSmMedium &&
        other.textSmBold == textSmBold &&
        other.textXs == textXs &&
        other.textXsBold == textXsBold &&
        other.textXsMedium == textXsMedium &&
        other.text2xs == text2xs &&
        other.text2xsBold == text2xsBold &&
        other.text2xsMedium == text2xsMedium;
  }

  @override
  int get hashCode => Object.hashAll([
        fontFamily,
        scale,
        headingXl,
        headingXlRegular,
        headingXlMedium,
        headingLg,
        headingLgRegular,
        headingLgMedium,
        headingMd,
        headingMdRegular,
        headingMdMedium,
        headingSm,
        headingSmRegular,
        headingSmMedium,
        headingXs,
        headingXsRegular,
        headingXsMedium,
        heading2xs,
        heading2xsRegular,
        heading2xsBold,
        textXl,
        textXlMedium,
        textXlBold,
        textLg,
        textLgBold,
        textLgMedium,
        textMd,
        textMdMedium,
        textMdBold,
        textSm,
        textSmMedium,
        textSmBold,
        textXs,
        textXsBold,
        textXsMedium,
        text2xs,
        text2xsBold,
        text2xsMedium,
      ]);
}
