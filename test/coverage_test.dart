import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meayar_flutter/meayar.dart';

Widget app(TextDirection direction, Widget child, {bool reduceMotion = false}) => MaterialApp(
      theme: MeayarTheme.createThemeData(brightness: Brightness.light),
      builder: (context, navigator) => MediaQuery(
        data: MediaQuery.of(context).copyWith(disableAnimations: reduceMotion),
        child: Directionality(textDirection: direction, child: navigator!),
      ),
      home: Scaffold(body: Center(child: SizedBox(width: 360, child: child))),
    );

/// Runs [body] once per text direction.
void both(String name, Future<void> Function(WidgetTester tester, TextDirection direction) body) {
  for (final direction in TextDirection.values) {
    testWidgets('$name (${direction.name})', (tester) => body(tester, direction));
  }
}

/// Asserts that [first] is on the reading-start side of [second].
void expectBefore(WidgetTester tester, Finder first, Finder second, TextDirection direction) {
  final delta = tester.getCenter(second).dx - tester.getCenter(first).dx;
  expect(direction == TextDirection.ltr ? delta : -delta, greaterThan(0));
}

const items = [
  MeayarButtonGroupItem(title: 'one', leading: Icon(Icons.add)),
  MeayarButtonGroupItem(title: 'two', trailing: Icon(Icons.remove)),
  MeayarButtonGroupItem(title: 'off', enabled: false),
];

void main() {
  both('segmented button reports taps, marks the selection, ignores disabled', (tester, dir) async {
    final handle = tester.ensureSemantics();
    final taps = <int>[];
    await tester.pumpWidget(app(
      dir,
      MeayarSegmentedButton(items: items, selectedIndex: 1, onItemSelected: taps.add),
    ));
    expectBefore(tester, find.text('one'), find.text('two'), dir);
    expectBefore(tester, find.byIcon(Icons.add), find.text('one'), dir);
    expectBefore(tester, find.text('two'), find.byIcon(Icons.remove), dir);
    expect(tester.getSemantics(find.text('one')), isSemantics(isSelected: false));
    expect(tester.getSemantics(find.text('two')), isSemantics(isSelected: true));
    await tester.tap(find.text('one'));
    await tester.tap(find.text('off'));
    expect(taps, [0]);
    handle.dispose();
  });

  both('button group reports taps in every variant and size', (tester, dir) async {
    for (final variant in [MeayarButtonVariant.primary, MeayarButtonVariant.secondary, MeayarButtonVariant.ghost]) {
      for (final size in MeayarButtonSize.values) {
        final taps = <int>[];
        await tester.pumpWidget(app(
          dir,
          // Unbounded width: a content-sized group does not wrap or shrink.
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: MeayarButtonGroup(
                items: items, variant: variant, size: size, fullWidth: false, onItemSelected: taps.add),
          ),
        ));
        await tester.tap(find.text('two'));
        await tester.tap(find.text('off'));
        expect(taps, [1], reason: '$variant $size');
        expect(tester.takeException(), isNull, reason: '$variant $size');
      }
    }
    await tester.pumpWidget(app(dir, MeayarButtonGroup(items: const [], onItemSelected: (_) {})));
    expect(find.byType(InkWell), findsNothing);
  });

  both('slider grows towards the reading end and can be disabled', (tester, dir) async {
    final values = <double>[];
    await tester.pumpWidget(app(dir, MeayarSlider(value: 0.5, onChanged: values.add)));
    final rect = tester.getRect(find.byType(Slider));
    await tester.tapAt(Offset(rect.right - 30, rect.center.dy));
    expect(values.single, dir == TextDirection.ltr ? greaterThan(0.8) : lessThan(0.2));

    await tester.pumpWidget(app(dir, MeayarSlider(value: 7, enabled: false, onChanged: values.add)));
    expect(tester.widget<Slider>(find.byType(Slider)).value, 1.0);
    await tester.tapAt(rect.center);
    expect(values, hasLength(1));
  });

  both('breadcrumbs report ancestors but not the current page', (tester, dir) async {
    final clicks = <int>[];
    await tester.pumpWidget(app(
      dir,
      MeayarBreadcrumbs(items: const ['home', 'services', 'form'], onItemClick: clicks.add),
    ));
    expectBefore(tester, find.text('home'), find.text('form'), dir);
    // The chevron mirrors itself, so it points to the next crumb in both directions.
    final chevron = tester.widget<Icon>(find.byIcon(MeayarIcons.chevronRight).first);
    expect(chevron.icon!.matchTextDirection, isTrue);
    await tester.tap(find.text('services'));
    await tester.tap(find.text('form'));
    expect(clicks, [1]);
  });

  both('accordion opens and closes', (tester, dir) async {
    final handle = tester.ensureSemantics();
    var presses = 0;
    await tester.pumpWidget(app(
      dir,
      MeayarAccordion(
        title: 'title',
        subtitle: 'subtitle',
        leading: const Icon(Icons.info),
        content: TextButton(onPressed: () => presses++, child: const Text('body')),
      ),
    ));
    expectBefore(tester, find.byIcon(Icons.info), find.text('title'), dir);
    expectBefore(tester, find.text('title'), find.byIcon(MeayarIcons.chevronDown), dir);
    expect(find.text('body').hitTestable(), findsNothing);
    expect(find.bySemanticsLabel('body'), findsNothing);
    expect(tester.getSemantics(find.text('title')), isSemantics(hasExpandedState: true, isExpanded: false));

    await tester.tap(find.text('title'));
    await tester.pumpAndSettle();
    expect(tester.getSemantics(find.text('title')), isSemantics(hasExpandedState: true, isExpanded: true));
    await tester.tap(find.text('body'));
    expect(presses, 1);

    await tester.tap(find.text('title'));
    await tester.pumpAndSettle();
    expect(find.text('body').hitTestable(), findsNothing);
    handle.dispose();
  });

  both('tabs report taps and mark the selection in both variants', (tester, dir) async {
    final handle = tester.ensureSemantics();
    for (final variant in MeayarTabStyle.values) {
      final taps = <int>[];
      await tester.pumpWidget(app(
        dir,
        MeayarTabs(tabs: const ['first', 'second'], selectedIndex: 0, variant: variant, onTabSelected: taps.add),
      ));
      await tester.pumpAndSettle();
      expectBefore(tester, find.text('first'), find.text('second'), dir);
      expect(tester.getSemantics(find.text('first')), isSemantics(isSelected: true), reason: variant.name);
      expect(tester.getSemantics(find.text('second')), isSemantics(isSelected: false), reason: variant.name);
      await tester.tap(find.text('second'));
      expect(taps, [1], reason: variant.name);
    }
    handle.dispose();
  });

  both('dividers: labelled lines flank the label, long labels do not overflow', (tester, dir) async {
    await tester.pumpWidget(app(
      dir,
      Column(mainAxisSize: MainAxisSize.min, children: [
        const MeayarDivider(thickness: 3),
        MeayarDivider(label: 'long label ' * 20),
        const SizedBox(height: 40, child: Row(children: [MeayarVerticalDivider(thickness: 5)])),
      ]),
    ));
    expect(tester.takeException(), isNull);
    final label = tester.getRect(find.textContaining('long label'));
    expect(label.width, lessThanOrEqualTo(360 * 0.7));
    Finder boxes(Type owner) => find.descendant(of: find.byType(owner).first, matching: find.byType(Container));
    expect(tester.getSize(boxes(MeayarDivider)), const Size(360, 3));
    expect(tester.getSize(boxes(MeayarVerticalDivider)), const Size(5, 40));
    final lines = find.descendant(of: find.byType(MeayarDivider).last, matching: find.byType(Container));
    expect(tester.getRect(lines.first).overlaps(label), isFalse);
    expect(tester.getRect(lines.last).overlaps(label), isFalse);
  });

  both('card is tappable only with onTap', (tester, dir) async {
    var taps = 0;
    await tester.pumpWidget(app(dir, MeayarCard(onTap: () => taps++, child: const Text('card'))));
    await tester.tap(find.text('card'));
    expect(taps, 1);
    await tester.pumpWidget(app(dir, const MeayarCard(child: Text('card'))));
    expect(tester.widget<InkWell>(find.byType(InkWell)).onTap, isNull);
  });

  both('service card shows metadata and runs both actions', (tester, dir) async {
    final calls = <String>[];
    await tester.pumpWidget(app(
      dir,
      SingleChildScrollView(
        child: MeayarServiceCard(
          title: 'service',
          description: 'about',
          icon: Icons.badge,
          tagText: 'tag',
          metaList: const [MeayarServiceMeta(icon: Icons.paid, label: 'fee', value: '100')],
          startServiceText: 'start',
          viewDetailsText: 'details',
          onStartService: () => calls.add('start'),
          onViewDetails: () => calls.add('details'),
        ),
      ),
    ));
    expect(tester.takeException(), isNull);
    expectBefore(tester, find.byIcon(Icons.badge), find.text('tag'), dir);
    expectBefore(tester, find.byIcon(Icons.paid), find.text('fee'), dir);
    expectBefore(tester, find.text('start'), find.text('details'), dir);
    expect(find.text('100'), findsOneWidget);
    await tester.tap(find.text('start'));
    await tester.tap(find.text('details'));
    expect(calls, ['start', 'details']);
  });

  both('tag taps and keeps icons on the reading sides, every colour and hierarchy', (tester, dir) async {
    for (final color in MeayarTagColor.values) {
      for (final hierarchy in MeayarTagHierarchy.values) {
        final size = MeayarTagSize.values[hierarchy.index];
        var taps = 0;
        await tester.pumpWidget(app(
          dir,
          Center(
            child: MeayarTag(
              text: 'tag',
              color: color,
              hierarchy: hierarchy,
              size: size,
              leading: const Icon(Icons.add),
              trailing: const Icon(Icons.close),
              onTap: () => taps++,
            ),
          ),
        ));
        expectBefore(tester, find.byIcon(Icons.add), find.text('tag'), dir);
        expectBefore(tester, find.text('tag'), find.byIcon(Icons.close), dir);
        await tester.tap(find.text('tag'));
        expect(taps, 1, reason: '$color $hierarchy $size');
      }
    }
  });

  both('progress bar clamps, spinner label follows the spinner', (tester, dir) async {
    await tester.pumpWidget(app(
      dir,
      const Column(mainAxisSize: MainAxisSize.min, children: [
        MeayarProgressBar(value: 1.7),
        MeayarSpinner(label: 'loading', size: MeayarSpinnerSize.lg),
      ]),
    ));
    expect(tester.widget<LinearProgressIndicator>(find.byType(LinearProgressIndicator)).value, 1.0);
    expect(tester.getSize(find.byType(CircularProgressIndicator)), const Size(36, 36));
    expectBefore(tester, find.byType(CircularProgressIndicator), find.text('loading'), dir);
  });

  both('badge caps the count and sits on the end corner', (tester, dir) async {
    await tester.pumpWidget(app(
      dir,
      const Center(child: MeayarBadge(count: 120, child: SizedBox.square(dimension: 48, key: Key('host')))),
    ));
    expect(find.text('99+'), findsOneWidget);
    expectBefore(tester, find.byKey(const Key('host')), find.text('99+'), dir);
    await tester.pumpWidget(app(dir, const Center(child: MeayarBadge())));
    expect(find.byType(Text), findsNothing);
  });

  testWidgets('skeleton pulses, and holds still with reduced motion', (tester) async {
    Color color() => (tester
            .widget<Container>(find.descendant(of: find.byType(MeayarSkeleton), matching: find.byType(Container)))
            .decoration! as BoxDecoration)
        .color!;
    await tester.pumpWidget(app(TextDirection.ltr, const MeayarSkeleton(height: 20)));
    final start = color();
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pump(const Duration(milliseconds: 100));
    expect(color(), isNot(start));

    await tester.pumpWidget(app(TextDirection.ltr, const MeayarSkeleton(height: 20), reduceMotion: true));
    await tester.pumpAndSettle();
    expect(tester.hasRunningAnimations, isFalse);
  });

  both('rating fills from the reading start and reports the tapped star', (tester, dir) async {
    await tester.pumpWidget(app(dir, const Center(child: MeayarRating(rating: 1.5))));
    expectBefore(tester, find.byIcon(MeayarIcons.star), find.byIcon(MeayarIcons.starHalf), dir);
    expectBefore(tester, find.byIcon(MeayarIcons.starHalf), find.byIcon(MeayarIcons.starOutline).first, dir);
    expect(find.byIcon(MeayarIcons.starOutline), findsNWidgets(3));

    final ratings = <double>[];
    await tester.pumpWidget(app(dir, Center(child: MeayarRating(rating: 0, onRatingChanged: ratings.add))));
    await tester.tap(find.byType(InkWell).at(3));
    expect(ratings, [4.0]);
  });

  both('checkbox, radio and switch report the new value unless disabled', (tester, dir) async {
    final changes = <Object>[];
    Widget controls({required bool enabled}) => app(
          dir,
          Column(mainAxisSize: MainAxisSize.min, children: [
            MeayarCheckbox(value: false, enabled: enabled, onChanged: changes.add, label: 'check', description: 'd1'),
            MeayarRadio<String>(
                value: 'r', groupValue: null, enabled: enabled, onChanged: changes.add, label: 'radio', description: 'd2'),
            MeayarSwitch(value: true, enabled: enabled, onChanged: changes.add, label: 'switch', description: 'd3'),
            MeayarCheckbox(value: true, enabled: enabled, onChanged: changes.add, semanticLabel: 'bare check'),
            MeayarRadio<String>(value: 'b', groupValue: 'b', enabled: enabled, onChanged: changes.add),
            MeayarSwitch(value: false, enabled: enabled, onChanged: changes.add),
          ]),
        );
    Future<void> tapAll() async {
      for (final label in ['check', 'radio', 'switch']) {
        await tester.tap(find.text(label));
      }
      for (var i = 3; i < 6; i++) {
        await tester.tap(find.byType(InkWell).at(i));
      }
      await tester.pumpAndSettle();
    }

    await tester.pumpWidget(controls(enabled: true));
    expectBefore(tester, find.byType(AnimatedContainer).first, find.text('check'), dir);
    await tapAll();
    expect(changes, [true, 'r', false, false, 'b', true]);

    changes.clear();
    await tester.pumpWidget(controls(enabled: false));
    await tapAll();
    expect(changes, isEmpty);
  });

  both('MeayarSnackbar.show replaces the current one and runs the action', (tester, dir) async {
    late BuildContext context;
    await tester.pumpWidget(app(dir, Builder(builder: (c) {
      context = c;
      return const SizedBox();
    })));
    var actions = 0;
    MeayarSnackbar.show(context, message: 'first');
    await tester.pumpAndSettle();
    MeayarSnackbar.show(context,
        message: 'second', variant: MeayarSnackbarStyle.success, actionLabel: 'undo', onAction: () => actions++);
    await tester.pumpAndSettle();
    expect(find.text('first'), findsNothing);
    expectBefore(tester, find.byIcon(MeayarIcons.checkCircle), find.text('second'), dir);
    expectBefore(tester, find.text('second'), find.text('undo'), dir);
    await tester.tap(find.text('undo'));
    await tester.pumpAndSettle();
    expect(actions, 1);
    expect(find.text('second'), findsNothing);
  });

  both('MeayarSnackbar.show without an action closes after its duration', (tester, dir) async {
    late BuildContext context;
    await tester.pumpWidget(app(dir, Builder(builder: (c) {
      context = c;
      return const SizedBox();
    })));
    MeayarSnackbar.show(context, message: 'saved', duration: const Duration(seconds: 1));
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    expect(find.text('saved'), findsNothing);
  });

  both('snackbar widget runs action and close in every variant', (tester, dir) async {
    for (final variant in MeayarSnackbarStyle.values) {
      final calls = <String>[];
      await tester.pumpWidget(app(
        dir,
        MeayarSnackbarWidget(
          message: 'msg',
          variant: variant,
          actionLabel: 'undo',
          onAction: () => calls.add('action'),
          onClose: () => calls.add('close'),
        ),
      ));
      expectBefore(tester, find.text('msg'), find.text('undo'), dir);
      expectBefore(tester, find.text('undo'), find.byIcon(MeayarIcons.close), dir);
      await tester.tap(find.text('undo'));
      await tester.tap(find.byIcon(MeayarIcons.close));
      expect(calls, ['action', 'close'], reason: variant.name);
    }
  });
}
