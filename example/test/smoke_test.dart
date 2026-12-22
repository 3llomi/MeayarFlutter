import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meayar_flutter/meayar.dart';
import 'package:meayar_flutter_example/main.dart';

final arabic = RegExp('[\u0600-\u06FF\u0750-\u077F\uFB50-\uFDFF\uFE70-\uFEFF]');

/// The language toggle and switcher name Arabic in Arabic in both languages.
const endonyms = {'عربي RTL', 'العربية'};

void expectNoArabic(WidgetTester t, String where) {
  final found = <String>{
    for (final w in t.allWidgets)
      ...[
        if (w is RichText) w.text.toPlainText(),
        if (w is EditableText) w.controller.text,
        if (w is Tooltip) w.message ?? '',
        if (w is Semantics) w.properties.label ?? '',
      ].where((s) => !endonyms.contains(s) && arabic.hasMatch(s)),
  };
  expect(found, isEmpty, reason: where);
}

void main() {
  setUpAll(() async {
    // Real metrics: the default test font is far wider than the shipped one.
    final loader = FontLoader('packages/meayar_flutter/Qomra');
    for (final w in ['regular', 'medium', 'bold']) {
      loader.addFont(
        rootBundle.load(
          'packages/meayar_flutter/assets/fonts/qomra_arabic_$w.ttf',
        ),
      );
    }
    await loader.load();
  });

  for (final lang in ['en', 'ar']) {
    testWidgets('every screen at 360 wide ($lang)', (t) async {
      String s(String en, String ar) => lang == 'en' ? en : ar;
      t.view.devicePixelRatio = 1.0;
      // Tall enough for the lazy lists to build every item.
      t.view.physicalSize = const Size(360, 20000);
      addTearDown(t.view.reset);

      Future<void> check(String where) async {
        expect(t.takeException(), isNull, reason: where);
        if (lang == 'en') expectNoArabic(t, where);
      }

      Future<void> tap(Finder f) async {
        await t.tap(f.first);
        await t.pump();
        await t.pump(const Duration(seconds: 1));
      }

      await t.pumpWidget(const MeayarApp());
      if (lang == 'en') await tap(find.text('English LTR'));
      await check('portal');

      await tap(find.text(s('Start Service', 'ابدأ الخدمة')));
      await check('portal dialog');
      await tap(find.text(s('Cancel', 'إلغاء')));

      Future<void> goTo(String en, String ar) => tap(
        find.descendant(
          of: find.byType(MeayarNavigationBar),
          matching: find.text(s(en, ar)),
        ),
      );

      await goTo('Components', 'المكوّنات');
      await check('catalog');

      await goTo('Foundations', 'الأساسيات');
      await check('foundations');

      await goTo('Digital ID', 'الهوية الرقمية');
      await check('auth: sign in');
      await tap(find.text(s('OTP code', 'التحقق بالرمز (OTP)')));
      await check('auth: otp');
      await tap(find.text(s('New account', 'حساب جديد')));
      await check('auth: new account');

      await goTo('Portal', 'البوابة');
      await tap(find.byIcon(MeayarIcons.menu));
      await check('drawer');
    });
  }
}
