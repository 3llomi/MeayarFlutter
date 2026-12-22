import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meayar_flutter/meayar.dart';

class _AnyMaterial extends LocalizationsDelegate<MaterialLocalizations> {
  const _AnyMaterial();

  @override
  bool isSupported(Locale locale) => true;

  @override
  Future<MaterialLocalizations> load(Locale locale) =>
      DefaultMaterialLocalizations.load(locale);

  @override
  bool shouldReload(_AnyMaterial old) => false;
}

class _AnyCupertino extends LocalizationsDelegate<CupertinoLocalizations> {
  const _AnyCupertino();

  @override
  bool isSupported(Locale locale) => true;

  @override
  Future<CupertinoLocalizations> load(Locale locale) =>
      DefaultCupertinoLocalizations.load(locale);

  @override
  bool shouldReload(_AnyCupertino old) => false;
}

Widget _app(Widget child, [Locale? locale]) => MeayarTheme(
      data: MeayarThemeData.light,
      child: MaterialApp(
        locale: locale,
        supportedLocales: [locale ?? const Locale('en')],
        localizationsDelegates: const [
          _AnyMaterial(),
          _AnyCupertino(),
          DefaultWidgetsLocalizations.delegate,
        ],
        home: Scaffold(body: SingleChildScrollView(child: child)),
      ),
    );

MeayarCalendar _calendar({
  MeayarCalendarType type = MeayarCalendarType.gregorian,
  int? firstDay,
  List<String>? labels,
  MeayarNumberingSystem numbering = MeayarNumberingSystem.latin,
}) =>
    MeayarCalendar(
      key: ValueKey(firstDay),
      selectedDate: DateTime(2026, 11, 20),
      calendarType: type,
      firstDayOfWeek: firstDay,
      customWeekdayLabels: labels,
      numberingSystem: numbering,
      onDateSelected: (_) {},
    );

/// A converter that runs one day behind the default.
class _Behind extends HijriConverter {
  const _Behind();

  @override
  HijriDate fromGregorian(DateTime d) =>
      HijriDate.fromGregorian(DateTime(d.year, d.month, d.day - 1));

  @override
  DateTime toGregorian(HijriDate h) {
    final d = h.toGregorian();
    return DateTime(d.year, d.month, d.day + 1);
  }
}

void main() {
  test('Hijri dates follow Umm al-Qura', () {
    // Anchors from ICU islamic-umalqura.
    expect(HijriDate.fromGregorian(DateTime(2026, 6, 16)).toString(),
        '1448-1-1 AH');
    expect(HijriDate(hYear: 1448, hMonth: 1, hDay: 1).toGregorian(),
        DateTime(2026, 6, 16));
    expect(const _Behind().daysInMonth(1447, 12),
        HijriDate.getDaysInMonth(1447, 12));
  });

  test('every day of the table round-trips and months chain', () {
    var previous = HijriDate.fromGregorian(DateTime(1882, 11, 12));
    expect(previous.toString(), '1300-1-1 AH');
    for (var i = 1;; i++) {
      final date = DateTime(1882, 11, 12 + i);
      final h = HijriDate.fromGregorian(date);
      if (h.hYear > 1600) break;
      expect(h.toGregorian(), date);
      if (h.hDay == 1) {
        expect(previous.hDay,
            HijriDate.getDaysInMonth(previous.hYear, previous.hMonth));
      } else {
        expect(h.hDay, previous.hDay + 1);
      }
      previous = h;
    }
    expect((previous.hYear, previous.hMonth), (1600, 12));
  });

  testWidgets('calendar follows the app locale, not the device', (t) async {
    t.platformDispatcher.localeTestValue = const Locale('en', 'US');
    addTearDown(t.platformDispatcher.clearLocaleTestValue);
    await t.pumpWidget(_app(_calendar(), const Locale('ar')));
    await t.pumpAndSettle();
    // Bare `ar` uses Levantine month names.
    expect(find.text('تشرين الثاني'), findsOneWidget);
  });

  testWidgets('custom weekday labels stay on their day', (t) async {
    const labels = ['su', 'mo', 'tu', 'we', 'th', 'fr', 'sa'];
    for (final first in [DateTime.saturday, DateTime.sunday, DateTime.monday]) {
      await t.pumpWidget(_app(_calendar(firstDay: first, labels: labels)));
      // 2026-11-20 is a Friday.
      expect(t.getCenter(find.text('fr')).dx,
          moreOrLessEquals(t.getCenter(find.text('20')).dx, epsilon: 1));
    }
  });

  testWidgets('Arabic-Indic digits are opt-in', (t) async {
    await t.pumpWidget(_app(Column(children: [
      _calendar(numbering: MeayarNumberingSystem.arabicIndic),
      const MeayarPagination(
          currentPage: 1,
          totalPages: 3,
          numberingSystem: MeayarNumberingSystem.arabicIndic),
      const MeayarStepper(
          steps: [MeayarStep(title: 'a')],
          currentStepIndex: 0,
          numberingSystem: MeayarNumberingSystem.arabicIndic),
    ])));
    expect(find.text('٢٠'), findsOneWidget);
    expect(find.text('٢٠٢٦'), findsOneWidget);
    expect(find.text('٣'), findsNWidgets(2)); // calendar day and page
    expect(find.text('3'), findsNothing);
  });

  testWidgets('date field marks Hijri and accepts formatter and converter',
      (t) async {
    final date = DateTime(2026, 6, 16);
    MeayarDatePicker picker({
      HijriConverter? converter,
      String Function(DateTime)? formatter,
      MeayarNumberingSystem numbering = MeayarNumberingSystem.latin,
    }) =>
        MeayarDatePicker(
          selectedDate: date,
          calendarType: MeayarCalendarType.hijri,
          hijriConverter: converter,
          dateFormatter: formatter,
          numberingSystem: numbering,
          onDateSelected: (_) {},
        );
    await t.pumpWidget(_app(
      Column(children: [
        picker(),
        picker(numbering: MeayarNumberingSystem.arabicIndic),
        picker(converter: const _Behind()),
        picker(formatter: (d) => 'day ${d.day}'),
      ]),
      const Locale('ar'),
    ));
    await t.pumpAndSettle();
    expect(find.text('1448/01/01 هـ'), findsOneWidget);
    expect(find.text('١٤٤٨/٠١/٠١ هـ'), findsOneWidget);
    expect(
        find.text(
            '1447/12/${HijriDate.getDaysInMonth(1447, 12)} هـ'),
        findsOneWidget);
    expect(find.text('day 16'), findsOneWidget);
  });

  testWidgets('OTP accepts Arabic-Indic and Persian digits', (t) async {
    String? code;
    await t.pumpWidget(
        _app(MeayarOtpInput(length: 6, onCompleted: (v) => code = v)));
    await t.enterText(find.byType(TextField), '١٢٣۴۵۶');
    expect(code, '123456');
  });
}
