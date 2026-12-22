import 'package:material_ui/material_ui.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meayar_flutter/meayar.dart';

const long =
    'Enter the eleven digit national number exactly as printed on the '
    'identity card issued by your civil registry office';

/// Sizes the screen and pumps [child]; any RenderFlex overflow fails the test.
Future<void> pumpAt(
  WidgetTester t,
  Widget child, {
  Size size = const Size(360, 640),
  double scale = 1.0,
}) async {
  t.view.devicePixelRatio = 1.0;
  t.view.physicalSize = size;
  t.platformDispatcher.textScaleFactorTestValue = scale;
  addTearDown(t.view.reset);
  addTearDown(t.platformDispatcher.clearAllTestValues);
  await t.pumpWidget(
    MaterialApp(
      theme: MeayarTheme.createThemeData(),
      home: Scaffold(body: Center(child: child)),
    ),
  );
}

Widget sized(double width, Widget child) =>
    SizedBox(width: width, child: child);

void main() {
  testWidgets('OTP boxes are 48x56 and shrink to fit a narrow parent', (
    t,
  ) async {
    Size box() => t.getSize(
      find
          .ancestor(
            of: find.byType(FittedBox),
            matching: find.byType(Container),
          )
          .first,
    );

    await pumpAt(t, sized(358, const MeayarOtpInput(length: 6, value: '1')));
    expect(box(), const Size(48, 56));

    await pumpAt(t, sized(184, const MeayarOtpInput(length: 6, value: '1')));
    expect(box(), const Size(24, 56));
  });

  testWidgets('pagination keeps 40px buttons and drops neighbours to fit', (
    t,
  ) async {
    await pumpAt(
      t,
      sized(328, const MeayarPagination(currentPage: 10, totalPages: 20)),
    );
    expect(find.text('10'), findsOneWidget);
    expect(find.text('20'), findsOneWidget);
    expect(find.text('9'), findsNothing);
    final button = find
        .ancestor(of: find.text('10'), matching: find.byType(Container))
        .first;
    expect(t.getSize(button).height, 40);
    final previous = find
        .ancestor(
          of: find.byIcon(MeayarIcons.chevronLeft),
          matching: find.byType(Container),
        )
        .first;
    expect(t.getSize(previous), const Size(40, 40));

    await pumpAt(
      t,
      sized(184, const MeayarPagination(currentPage: 10, totalPages: 20)),
    );
    expect(find.text('10 / 20'), findsOneWidget);
  });

  testWidgets('dialog scrolls to its actions on a short screen', (t) async {
    var confirmed = false;
    await pumpAt(
      t,
      MeayarDialog(
        title: 'Title',
        description: '$long $long $long',
        confirmText: 'OK',
        onConfirm: () => confirmed = true,
      ),
      size: const Size(640, 360),
      scale: 2.0,
    );
    await t.ensureVisible(find.text('OK'));
    await t.pumpAndSettle();
    await t.tap(find.text('OK'));
    expect(confirmed, isTrue);
  });

  testWidgets('dialog still lays out Flexible content', (t) async {
    await pumpAt(
      t,
      MeayarDialog(
        title: 'Title',
        content: Flexible(child: ListView(shrinkWrap: true)),
      ),
    );
    expect(t.takeException(), isNull);
  });

  testWidgets('date picker actions stay on screen in landscape', (t) async {
    DateTime? picked;
    await pumpAt(
      t,
      MeayarDatePicker(
        selectedDate: DateTime(2026, 3, 15),
        onDateSelected: (d) => picked = d,
        confirmText: 'OK',
      ),
      size: const Size(640, 360),
    );
    await t.tap(find.byType(InkWell).first);
    await t.pumpAndSettle();
    // No scrolling before the tap.
    await t.tap(find.text('OK'));
    expect(picked, DateTime(2026, 3, 15));
  });

  testWidgets('long button label wraps to two lines', (t) async {
    await pumpAt(t, sized(200, MeayarButton(text: long, onPressed: () {})));
    final text = t.renderObject<RenderParagraph>(find.text(long));
    expect(text.maxLines, 2);
    expect(text.size.height, greaterThan(text.text.style!.fontSize! * 2));
  });

  testWidgets('snackbar action sits beside the message, or below if too wide', (
    t,
  ) async {
    Widget bar(String message) => sized(
      360,
      MeayarSnackbarWidget(
        message: message,
        actionLabel: 'Undo',
        onActionClick: () {},
      ),
    );

    await pumpAt(t, bar('Saved'));
    expect(
      t.getCenter(find.text('Undo')).dy,
      moreOrLessEquals(t.getCenter(find.text('Saved')).dy, epsilon: 2),
    );

    await pumpAt(t, bar(long));
    expect(
      t.getTopLeft(find.text('Undo')).dy,
      greaterThanOrEqualTo(t.getBottomLeft(find.text(long)).dy),
    );
  });

  testWidgets('tooltip stays on screen at the corner', (t) async {
    await pumpAt(
      t,
      const Align(
        alignment: Alignment.topLeft,
        child: MeayarTooltipBox(tooltipText: long, child: Icon(Icons.help)),
      ),
    );
    await t.tap(find.byType(MeayarTooltipBox));
    await t.pump();
    final r = t.getRect(find.byType(MeayarTooltip));
    expect(r.left, greaterThanOrEqualTo(8));
    expect(r.top, greaterThanOrEqualTo(8));
    expect(r.right, lessThanOrEqualTo(352));
  });

  testWidgets('long field label wraps instead of overflowing', (t) async {
    await pumpAt(
      t,
      sized(280, const MeayarTextField(label: long, isMandatory: true)),
      size: const Size(360, 1600),
      scale: 2.0,
    );
    expect(t.takeException(), isNull);
  });

  testWidgets('empty state scrolls on a short screen', (t) async {
    await pumpAt(
      t,
      MeayarEmptyState(
        title: 'Nothing here',
        description: long,
        actionText: 'Try again',
        onActionClick: () {},
        secondaryActionText: 'Back to home',
        onSecondaryActionClick: () {},
      ),
      size: const Size(280, 400),
      scale: 2.0,
    );
    expect(t.takeException(), isNull);
  });

  testWidgets('top app bar stays 56 high at large text', (t) async {
    await pumpAt(
      t,
      const MeayarTopAppBar(title: 'Profile', subtitle: 'Settings'),
      scale: 2.0,
    );
    expect(t.getSize(find.byType(MeayarTopAppBar)).height, 56);
  });

  testWidgets('pill tabs scroll instead of splitting a word', (tester) async {
    await tester.pumpWidget(MaterialApp(
      theme: MeayarTheme.createThemeData(brightness: Brightness.light),
      home: Scaffold(
        body: Center(
          child: SizedBox(
            width: 200,
            child: MeayarTabs(
              tabs: const ['Sign in', 'Verification', 'Appointments'],
              selectedIndex: 0,
              onTabSelected: (_) {},
              variant: MeayarTabStyle.pill,
            ),
          ),
        ),
      ),
    ));
    final word = tester.renderObject<RenderParagraph>(find.text('Appointments'));
    expect(word.size.height, tester.getSize(find.text('Verification')).height);
    expect(word.getBoxesForSelection(const TextSelection(baseOffset: 0, extentOffset: 12)), hasLength(1));
    expect(find.byType(SingleChildScrollView), findsOneWidget);
  });
}
