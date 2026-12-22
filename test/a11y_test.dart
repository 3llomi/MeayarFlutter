import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meayar_flutter/meayar.dart';
import 'package:meayar_flutter/src/core/widgets/meayar_tap_target.dart';

Future<void> pump(WidgetTester tester, Widget child, {bool reduceMotion = false}) =>
    tester.pumpWidget(MaterialApp(
      theme: MeayarTheme.createThemeData(brightness: Brightness.light),
      builder: (context, app) => MediaQuery(
        data: MediaQuery.of(context).copyWith(disableAnimations: reduceMotion),
        child: app!,
      ),
      home: Scaffold(body: Center(child: child)),
    ));

Finder ringPainter() => find.byWidgetPredicate((w) =>
    w is CustomPaint && w.foregroundPainter.runtimeType.toString() == '_RingPainter');

Future<void> press(WidgetTester tester, LogicalKeyboardKey key) async {
  await tester.sendKeyEvent(key);
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('controls announce their state', (tester) async {
    final handle = tester.ensureSemantics();
    await pump(
      tester,
      Column(mainAxisSize: MainAxisSize.min, children: [
        MeayarCheckbox(value: true, onChanged: (_) {}, label: 'agree'),
        MeayarRadio<int>(value: 1, groupValue: 1, onChanged: (_) {}, semanticLabel: 'one'),
        MeayarSwitch(value: false, onChanged: (_) {}, semanticLabel: 'alerts'),
      ]),
    );
    expect(tester.getSemantics(find.text('agree')),
        isSemantics(label: 'agree', isChecked: true, hasTapAction: true));
    expect(tester.getSemantics(find.bySemanticsLabel('one')),
        isSemantics(label: 'one', isChecked: true, isInMutuallyExclusiveGroup: true));
    expect(tester.getSemantics(find.bySemanticsLabel('alerts')),
        isSemantics(label: 'alerts', hasToggledState: true, isToggled: false));
    handle.dispose();
  });

  testWidgets('text field and OTP have accessible names', (tester) async {
    final handle = tester.ensureSemantics();
    await pump(
      tester,
      const Column(mainAxisSize: MainAxisSize.min, children: [
        MeayarTextField(label: 'name'),
        MeayarOtpInput(length: 4),
      ]),
    );
    expect(tester.getSemantics(find.byType(TextField).first),
        isSemantics(label: 'name', isTextField: true));
    expect(tester.getSemantics(find.byType(TextField).last),
        isSemantics(label: 'Verification code', isTextField: true));
    expect(tester.widget<TextField>(find.byType(TextField).last).autofillHints,
        [AutofillHints.oneTimeCode]);
    handle.dispose();
  });

  testWidgets('unlabelled checkbox works from the keyboard and shows the ring', (tester) async {
    var value = false;
    await pump(tester, MeayarCheckbox(value: false, onChanged: (v) => value = v));
    expect(ringPainter(), findsNothing);
    await press(tester, LogicalKeyboardKey.tab);
    expect(ringPainter(), findsOneWidget);
    await press(tester, LogicalKeyboardKey.space);
    expect(value, isTrue);
  });

  testWidgets('snackbar action and close are keyboard reachable', (tester) async {
    final log = <String>[];
    await pump(
      tester,
      MeayarSnackbarWidget(
        message: 'm',
        actionLabel: 'undo',
        onActionClick: () => log.add('action'),
        onDismissClick: () => log.add('close'),
      ),
    );
    for (var i = 0; i < 2; i++) {
      await press(tester, LogicalKeyboardKey.tab);
      await press(tester, LogicalKeyboardKey.enter);
    }
    expect(log, ['action', 'close']);
  });

  testWidgets('modal drawer keeps focus inside and closes on Escape', (tester) async {
    final controller = MeayarDrawerController();
    addTearDown(controller.dispose);
    var behind = 0;
    await pump(
      tester,
      MeayarModalNavigationDrawer(
        controller: controller,
        drawerContent: TextButton(onPressed: () {}, child: const Text('inside')),
        child: Center(child: TextButton(onPressed: () => behind++, child: const Text('behind'))),
      ),
    );
    await press(tester, LogicalKeyboardKey.tab);
    controller.open();
    await tester.pumpAndSettle();
    for (var i = 0; i < 3; i++) {
      await press(tester, LogicalKeyboardKey.tab);
      await press(tester, LogicalKeyboardKey.enter);
    }
    expect(behind, 0);
    await press(tester, LogicalKeyboardKey.escape);
    expect(controller.isOpen, isFalse);
  });

  testWidgets('small controls take taps within 48px', (tester) async {
    var taps = 0;
    await pump(tester, MeayarButton(text: 'x', size: MeayarButtonSize.xs, onPressed: () => taps++));
    await tester.tapAt(tester.getCenter(find.text('x')) + const Offset(0, 22));
    expect(taps, 1);
  });

  testWidgets('skeleton does not animate under reduced motion', (tester) async {
    await pump(tester, const MeayarSkeleton(width: 10, height: 10), reduceMotion: true);
    expect(tester.hasRunningAnimations, isFalse);
  });

  testWidgets('high contrast filter keeps app state across the toggle', (tester) async {
    final key = GlobalKey<State<MeayarTextField>>();
    Future<void> build(bool on) =>
        pump(tester, MeayarHighContrast(enabled: on, child: MeayarTextField(key: key)));
    await build(false);
    final state = key.currentState;
    await build(true);
    expect(key.currentState, same(state));
    expect(
      tester.widget<ColorFiltered>(find.byType(ColorFiltered)).colorFilter,
      const ColorFilter.matrix(<double>[
        1.35, 0, 0, 0, -44.625, //
        0, 1.35, 0, 0, -44.625, //
        0, 0, 1.35, 0, -44.625, //
        0, 0, 0, 1, 0,
      ]),
    );
  });

  testWidgets('labels of unnamed buttons', (tester) async {
    final handle = tester.ensureSemantics();
    await pump(
      tester,
      Column(mainAxisSize: MainAxisSize.min, children: [
        MeayarPagination(currentPage: 2, totalPages: 3, onPageChanged: (_) {}),
        MeayarToast(title: 't', onClose: () {}),
      ]),
    );
    for (final label in ['Previous page', 'Next page', 'Close']) {
      expect(find.bySemanticsLabel(label), findsOneWidget);
    }
    expect(tester.getSemantics(find.bySemanticsLabel('Page 2')), isSemantics(isSelected: true));
    handle.dispose();
  });

  testWidgets('pagination gives each button its own 48px slot at 328', (tester) async {
    final pages = <int>[];
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: Center(
          child: SizedBox(
            width: 328,
            child: MeayarPagination(currentPage: 10, totalPages: 20, onPageChanged: pages.add),
          ),
        ),
      ),
    ));
    final centre = tester.getCenter(find.text('10'));
    for (final dx in [-23.0, 23.0]) {
      await tester.tapAt(centre + Offset(dx, 23));
    }
    expect(pages, [10, 10]);
    expect(tester.takeException(), isNull);
  });

  testWidgets('select options show the focus ring on keyboard focus', (tester) async {
    FocusManager.instance.highlightStrategy = FocusHighlightStrategy.alwaysTraditional;
    addTearDown(() => FocusManager.instance.highlightStrategy = FocusHighlightStrategy.automatic);
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: MeayarSelect<String>(items: const ['a', 'b'], selectedItem: null, itemLabel: (v) => v, onItemSelected: (_) {}),
      ),
    ));
    await tester.tap(find.byType(MeayarSelect<String>));
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pumpAndSettle();
    final ringed = find.descendant(
      of: find.byType(PopupMenuItem<String>),
      matching: find.byWidgetPredicate((w) => w is CustomPaint && w.foregroundPainter != null),
    );
    expect(ringed, findsOneWidget);
  });

  testWidgets('every pagination slot edge selects its own page at 328 and 360', (tester) async {
    for (final width in [328.0, 360.0]) {
      for (final (current, total, labels) in [(10, 20, false), (10, 20, true), (4, 7, false), (2, 5, false), (2, 3, true)]) {
        final taps = <int>[];
        await tester.pumpWidget(MaterialApp(
          home: Scaffold(
            body: Center(
              child: SizedBox(
                width: width,
                child: MeayarPagination(currentPage: current, totalPages: total, showLabels: labels, previousLabel: 'p', nextLabel: 'n', onPageChanged: taps.add),
              ),
            ),
          ),
        ));
        final why = '$current/$total labels=$labels at $width';
        expect(tester.takeException(), isNull, reason: why);
        final slots = <(int, Rect)>[
          for (var page = 1; page <= total; page++)
            if (find.text('$page').evaluate().isNotEmpty)
              (page, tester.getRect(find.ancestor(of: find.text('$page'), matching: find.byType(MeayarTapTarget)))),
          for (final (page, icon) in [(current - 1, MeayarIcons.chevronLeft), (current + 1, MeayarIcons.chevronRight)])
            (page, tester.getRect(find.ancestor(of: find.byIcon(icon), matching: find.byType(MeayarTapTarget)))),
        ];
        for (final (page, slot) in slots) {
          expect(slot.width, greaterThanOrEqualTo(48), reason: why);
          expect(slot.height, greaterThanOrEqualTo(48), reason: why);
          taps.clear();
          for (final at in [slot.topLeft + const Offset(1, 1), slot.bottomRight - const Offset(1, 1)]) {
            await tester.tapAt(at);
          }
          expect(taps, [page, page], reason: '$why page $page');
        }
        expect(find.text('n').evaluate().isNotEmpty, labels && total == 3, reason: why);
      }
    }
  });
}
