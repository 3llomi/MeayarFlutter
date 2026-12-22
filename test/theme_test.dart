import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meayar_flutter/meayar.dart';

Future<void> pump(WidgetTester tester, Widget child, {MeayarThemeData data = MeayarThemeData.light}) {
  return tester.pumpWidget(MaterialApp(
    theme: MeayarTheme.createThemeData(meayarData: data),
    home: Scaffold(body: child),
  ));
}

Color? colorOf(WidgetTester tester, String text) => tester.widget<Text>(find.text(text)).style!.color;

void main() {
  test('custom font family reaches every style that was not set explicitly', () {
    const typography = MeayarTypography(fontFamily: 'Cairo', textMd: TextStyle(fontFamily: 'Amiri'));
    expect(typography.headingXl.fontFamily, 'Cairo');
    expect(typography.text2xsMedium.fontFamily, 'Cairo');
    expect(typography.textMd.fontFamily, 'Amiri');
    expect(const MeayarTypography().textSm.copyWith(fontFamily: 'Cairo').fontFamily, 'Cairo');
    expect(const MeayarTypography().copyWith(fontFamily: 'Cairo').textSm.fontFamily, 'Cairo');
    expect(const MeayarTypography().textSm.fontFamilyFallback, ['IBM Plex Sans Arabic']);
  });

  test('copyWith replaces only the given token', () {
    final colors = MeayarColors.light.copyWith(textBrand: Colors.red);
    expect(colors.textBrand, Colors.red);
    expect(colors.textPrimary, MeayarColors.light.textPrimary);
    final shapes = const MeayarShapes().copyWith(small: BorderRadius.zero);
    expect(shapes.small, BorderRadius.zero);
    expect(shapes.medium, const BorderRadius.all(Radius.circular(10)));
  });

  test('createThemeData follows the data brightness and maps scheme colours', () {
    final theme = MeayarTheme.createThemeData(meayarData: MeayarThemeData.dark);
    expect(theme.brightness, Brightness.dark);
    expect(theme.colorScheme.brightness, Brightness.dark);
    expect(theme.colorScheme.onSurfaceVariant, const Color(0xFFC1C7D0));
    expect(theme.colorScheme.inverseSurface, const Color(0xFFFFFFFF));
    expect(theme.colorScheme.onInverseSurface, const Color(0xFF0D0D12));
    expect(theme.inputDecorationTheme.hintStyle!.color, const Color(0xFFA4ACB9));
  });

  testWidgets('placeholders are readable and stay dimmed when disabled', (tester) async {
    await pump(
      tester,
      Column(children: [
        const MeayarTextField(placeholder: 'field'),
        MeayarSelect<String>(placeholder: 'select', items: const [], selectedItem: null, itemLabel: (s) => s, onItemSelected: (_) {}),
        MeayarSelect<String>(
            placeholder: 'off', enabled: false, items: const [], selectedItem: null, itemLabel: (s) => s, onItemSelected: (_) {}),
        MeayarDatePicker(placeholder: 'date', selectedDate: null, onDateSelected: (_) {}),
      ]),
    );
    expect(tester.widget<TextField>(find.byType(TextField)).decoration!.hintStyle!.color, const Color(0xFF666D80));
    expect(colorOf(tester, 'select'), const Color(0xFF666D80));
    expect(colorOf(tester, 'date'), const Color(0xFF666D80));
    expect(colorOf(tester, 'off'), const Color(0xFFA4ACB9));
  });

  testWidgets('dark snackbars are outlined and the brand one keeps the light colours', (tester) async {
    await pump(
      tester,
      const MeayarSnackbarWidget(message: 'm', actionLabel: 'a', style: MeayarSnackbarStyle.brand),
      data: MeayarThemeData.dark,
    );
    final material = tester.widget<Material>(find.ancestor(of: find.text('m'), matching: find.byType(Material)).first);
    expect(material.color, const Color(0xFF094239));
    expect((material.shape! as RoundedRectangleBorder).side.color, const Color(0xFF666D80));
    expect(colorOf(tester, 'm'), Colors.white);
    expect(colorOf(tester, 'a'), const Color(0xFFC6B893));
  });

  testWidgets('dark primary alert description is opaque', (tester) async {
    await pump(
      tester,
      const MeayarAlert(title: 't', description: 'd', style: MeayarAlertStyle.primary),
      data: MeayarThemeData.dark,
    );
    expect(colorOf(tester, 'd'), const Color(0xFF0D0D12));
  });

  testWidgets('weak-contrast tokens: upcoming step, rating star', (tester) async {
    await pump(
      tester,
      const Column(children: [
        MeayarStepper(currentStepIndex: 0, steps: [MeayarStep(title: 'now'), MeayarStep(title: 'next')]),
        MeayarRating(rating: 5),
      ]),
    );
    expect(colorOf(tester, 'next'), const Color(0xFF666D80));
    expect(tester.widget<Icon>(find.byIcon(MeayarIcons.star).first).color, const Color(0xFFFFA800));
  });

  testWidgets('dark off switch stands out from a disabled one', (tester) async {
    await pump(tester, MeayarSwitch(value: false, onChanged: (_) {}), data: MeayarThemeData.dark);
    final track = tester.widget<AnimatedContainer>(find.byType(AnimatedContainer)).decoration! as BoxDecoration;
    expect(track.color, const Color(0xFF666D80));
    final theme = MeayarTheme.createThemeData(meayarData: MeayarThemeData.dark);
    expect(theme.switchTheme.trackColor!.resolve({}), const Color(0xFF666D80));
  });
}
