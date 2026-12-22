import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:meayar_flutter/meayar.dart';

// Official values: (size, line height) for mobile, tablet, desktop, then the
// styles in Regular, Medium, Bold order.
List<((int, int), (int, int), (int, int), List<TextStyle>)> rows(MeayarTypography t) => [
      ((40, 48), (60, 72), (86, 104), [t.headingXlRegular, t.headingXlMedium, t.headingXl]),
      ((36, 44), (50, 60), (72, 88), [t.headingLgRegular, t.headingLgMedium, t.headingLg]),
      ((32, 40), (44, 52), (60, 72), [t.headingMdRegular, t.headingMdMedium, t.headingMd]),
      ((28, 36), (40, 48), (50, 60), [t.headingSmRegular, t.headingSmMedium, t.headingSm]),
      ((24, 32), (32, 40), (40, 48), [t.headingXsRegular, t.headingXsMedium, t.headingXs]),
      ((20, 24), (28, 36), (32, 40), [t.heading2xsRegular, t.heading2xs, t.heading2xsBold]),
      ((20, 28), (20, 28), (24, 30), [t.textXl, t.textXlMedium, t.textXlBold]),
      ((18, 28), (18, 28), (18, 28), [t.textLg, t.textLgMedium, t.textLgBold]),
      ((16, 24), (16, 24), (16, 24), [t.textMd, t.textMdMedium, t.textMdBold]),
      ((14, 20), (14, 20), (14, 20), [t.textSm, t.textSmMedium, t.textSmBold]),
      ((12, 18), (12, 18), (12, 18), [t.textXs, t.textXsMedium, t.textXsBold]),
      ((10, 14), (10, 14), (10, 14), [t.text2xs, t.text2xsMedium, t.text2xsBold]),
    ];

void main() {
  test('all 36 official text styles have the official size, line height and weight', () {
    for (final scale in MeayarTypographyScale.values) {
      final typography = MeayarTypography(scale: scale, fontFamily: 'Cairo');
      for (final (mobile, tablet, desktop, styles) in rows(typography)) {
        final (size, line) = switch (scale) {
          MeayarTypographyScale.mobile => mobile,
          MeayarTypographyScale.tablet => tablet,
          MeayarTypographyScale.desktop => desktop,
        };
        for (final (i, style) in styles.indexed) {
          final reason = '$scale $size/$line #$i';
          expect(style.fontSize, size, reason: reason);
          expect(style.height! * style.fontSize!, closeTo(line, 1e-9), reason: reason);
          // headingSm and headingXs keep w600, which Qomra maps to its Bold file.
          final expected = [FontWeight.w400, FontWeight.w500, FontWeight.w700][i];
          final semiBold = i == 2 && (mobile.$1 == 28 || mobile.$1 == 24);
          expect(style.fontWeight, semiBold ? FontWeight.w600 : expected, reason: reason);
          expect(style.fontFamily, 'Cairo', reason: reason);
        }
      }
    }
  });

  test('scale survives copyWith and applyColor', () {
    final desktop = const MeayarTypography().copyWith(scale: MeayarTypographyScale.desktop);
    expect(desktop.headingXlRegular.fontSize, 86);
    expect(desktop.applyColor(Colors.red).copyWith(fontFamily: 'Cairo').headingXl.fontSize, 86);
    expect(desktop, isNot(const MeayarTypography()));
  });
}
