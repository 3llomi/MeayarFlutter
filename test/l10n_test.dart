import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meayar_flutter/meayar.dart';

final _arabic = RegExp(r'[\u0600-\u06FF]');

Future<void> _pump(
  WidgetTester tester,
  String language,
  Widget child, {
  LocalizationsDelegate<MeayarLocalizations> delegate = MeayarLocalizations.delegate,
}) async {
  tester.view.physicalSize = const Size(800, 2400);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(MaterialApp(
    locale: Locale(language),
    supportedLocales: const [Locale('en'), Locale('ar'), Locale('fr')],
    localizationsDelegates: [delegate, ...GlobalMaterialLocalizations.delegates],
    theme: MeayarTheme.createThemeData(brightness: Brightness.light),
    home: Scaffold(body: SingleChildScrollView(child: child)),
  ));
  await tester.pumpAndSettle();
}

/// Every visible string and tooltip.
List<String> _texts(WidgetTester tester) => [
      for (final t in tester.widgetList<RichText>(find.byType(RichText))) t.text.toPlainText(),
      for (final t in tester.widgetList<Tooltip>(find.byType(Tooltip))) t.message ?? '',
    ];

Widget _everything() => Column(
      children: [
        const MeayarOfficialBanner(),
        MeayarCookieConsent(onAcceptAll: () {}, onCustomize: () {}, onDecline: () {}),
        MeayarFileUpload(
          onSelectFiles: () {},
          files: const [MeayarFileItem(id: '1', name: 'a.pdf', sizeString: '1 MB', isError: true)],
        ),
        MeayarServiceCard(title: 't', description: 'd', onStartService: () {}, onViewDetails: () {}),
        MeayarDocumentCard(title: 't', fileType: 'PDF', fileSize: '1 MB', onDownload: () {}),
        const MeayarPageFeedback(),
        MeayarAccessibilityToolbar(
          onFontScaleDecrease: () {},
          onFontScaleReset: () {},
          onFontScaleIncrease: () {},
          isHighContrast: false,
          onToggleHighContrast: (_) {},
        ),
        SizedBox(
          height: 500,
          child: MeayarDrawerContent(
            items: const [],
            onItemSelected: (_) {},
            userName: 'John Doe',
            userNationalId: '123',
            onLogoutClick: () {},
          ),
        ),
        MeayarTopAppBar(title: 't', onNavigationClick: () {}),
        MeayarDatePicker(selectedDate: null, onDateSelected: (_) {}),
        MeayarPagination(currentPage: 2, totalPages: 3, showLabels: true, onPageChanged: (_) {}),
        const MeayarDialog(title: 't'),
      ],
    );

void main() {
  testWidgets('English app shows no Arabic defaults', (tester) async {
    await _pump(tester, 'en', _everything());
    expect(_texts(tester).where(_arabic.hasMatch), isEmpty);
    expect(find.text('Syrian Arab Republic • Unified Digital Services Portal'), findsOneWidget);
    expect(find.text('Click to select a file from your device'), findsOneWidget);
    expect(find.text('National ID: 123'), findsOneWidget);
    expect(find.byTooltip('Back'), findsOneWidget);

    await tester.tap(find.text('Yes 👍'));
    await tester.pumpAndSettle();
    expect(find.text('Thank you for helping us improve our services!'), findsOneWidget);
  });

  for (final language in ['ar', 'fr']) {
    testWidgets('$language app shows Arabic defaults', (tester) async {
      await _pump(tester, language, _everything());
      expect(find.text('الجمهورية العربية السورية • بوابة الخدمات الرقمية الموحدة'), findsOneWidget);
      expect(find.text('انقر لاختيار ملف من جهازك'), findsOneWidget);
      expect(find.text('الرقم الوطني: 123'), findsOneWidget);
      expect(find.byTooltip('رجوع'), findsOneWidget);
    });
  }

  for (final type in MeayarCalendarType.values) {
    testWidgets('date picker ${type.name} dialog chrome is English', (tester) async {
      await _pump(tester, 'en',
          MeayarDatePicker(selectedDate: null, onDateSelected: (_) {}, calendarType: type));
      await tester.tap(find.text('Select date...'));
      await tester.pumpAndSettle();
      final kind = type == MeayarCalendarType.hijri ? 'Hijri' : 'Gregorian';
      expect(find.text('Select Date ($kind)'), findsOneWidget);
      expect(find.text('Confirm'), findsOneWidget);
      expect(find.text('Cancel'), findsOneWidget);
    });
  }

  testWidgets('MeayarDialog.show is English', (tester) async {
    await _pump(
      tester,
      'en',
      Builder(
        builder: (context) => TextButton(
          onPressed: () => MeayarDialog.show<void>(context: context, title: 't'),
          child: const Text('open'),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(find.text('Confirm'), findsOneWidget);
    expect(find.text('Cancel'), findsOneWidget);
  });

  testWidgets('custom delegate strings reach widgets, pagination included', (tester) async {
    await _pump(
      tester,
      'ar',
      Column(children: [
        MeayarPagination(currentPage: 2, totalPages: 3, showLabels: true, onPageChanged: (_) {}),
        const MeayarOfficialBanner(),
      ]),
      delegate: _Custom(MeayarLocalizations.arabic.copyWith(
        paginationPrevious: 'X-prev',
        paginationNext: 'X-next',
        officialBannerTitle: 'X-title',
      )),
    );
    expect(find.text('X-prev'), findsOneWidget);
    expect(find.text('X-next'), findsOneWidget);
    expect(find.text('X-title • بوابة الخدمات الرقمية الموحدة'), findsOneWidget);
  });

  testWidgets('explicit texts win over translations', (tester) async {
    await _pump(tester, 'en', const MeayarOfficialBanner(title: 'A', subtitle: 'B'));
    expect(find.text('A • B'), findsOneWidget);
  });

  testWidgets('English banner and feedback fit a 320 px screen', (tester) async {
    await _pump(
      tester,
      'en',
      const SizedBox(width: 320, child: Column(children: [MeayarOfficialBanner(), MeayarPageFeedback()])),
    );
    expect(tester.takeException(), isNull);
  });
}

class _Custom extends LocalizationsDelegate<MeayarLocalizations> {
  const _Custom(this.value);

  final MeayarLocalizations value;

  @override
  bool isSupported(Locale locale) => true;

  @override
  Future<MeayarLocalizations> load(Locale locale) async => value;

  @override
  bool shouldReload(_Custom old) => false;
}
