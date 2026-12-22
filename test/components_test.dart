import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meayar_flutter/meayar.dart';

Future<void> pump(WidgetTester tester, Widget child, {TextDirection direction = TextDirection.ltr}) =>
    tester.pumpWidget(MaterialApp(
      theme: MeayarTheme.createThemeData(brightness: Brightness.light),
      home: Directionality(
        textDirection: direction,
        child: Scaffold(body: Center(child: child)),
      ),
    ));

Future<void> press(WidgetTester tester, LogicalKeyboardKey key) async {
  await tester.sendKeyEvent(key);
  await tester.pumpAndSettle();
}

const choices = [
  MeayarChoice(value: 'a', label: 'Alpha'),
  MeayarChoice(value: 'b', label: 'Beta', enabled: false),
  MeayarChoice(value: 'c', label: 'Gamma'),
];

void main() {
  testWidgets('checkbox group validates, toggles and saves', (tester) async {
    final form = GlobalKey<FormState>();
    var values = <String>{};
    Set<String>? saved;
    await pump(
      tester,
      Form(
        key: form,
        child: StatefulBuilder(
          builder: (context, setState) => MeayarCheckboxGroup<String>(
            label: 'Contact',
            choices: choices,
            values: values,
            onChanged: (v) => setState(() => values = v),
            validator: (v) => v!.isEmpty ? 'Pick one' : null,
            onSaved: (v) => saved = v,
          ),
        ),
      ),
    );
    expect(form.currentState!.validate(), isFalse);
    await tester.pump();
    expect(find.text('Pick one'), findsOneWidget);

    await tester.tap(find.text('Alpha'));
    await tester.tap(find.text('Beta'));
    await tester.pump();
    await tester.tap(find.text('Gamma'));
    await tester.pump();
    expect(values, {'a', 'c'});
    expect(form.currentState!.validate(), isTrue);
    form.currentState!.save();
    expect(saved, {'a', 'c'});
  });

  for (final direction in TextDirection.values) {
    testWidgets('radio group is one tab stop with arrow selection, ${direction.name}', (tester) async {
      String? value = 'c';
      await pump(
        tester,
        direction: direction,
        StatefulBuilder(
          builder: (context, setState) => Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              MeayarRadioGroup<String>(
                orientation: Axis.horizontal,
                choices: choices,
                groupValue: value,
                onChanged: (v) => setState(() => value = v),
              ),
              TextButton(onPressed: () => value = 'after', child: const Text('after')),
            ],
          ),
        ),
      );
      final forward = direction == TextDirection.ltr
          ? LogicalKeyboardKey.arrowRight
          : LogicalKeyboardKey.arrowLeft;
      await press(tester, LogicalKeyboardKey.tab);
      await press(tester, forward); // wraps from Gamma to Alpha
      expect(value, 'a');
      await press(tester, forward); // skips disabled Beta
      expect(value, 'c');
      await press(tester, LogicalKeyboardKey.arrowUp);
      expect(value, 'a');
      await press(tester, LogicalKeyboardKey.tab);
      await press(tester, LogicalKeyboardKey.enter);
      expect(value, 'after');
    });
  }

  testWidgets('radio group and link announce their role', (tester) async {
    final handle = tester.ensureSemantics();
    var opened = 0;
    await pump(
      tester,
      Column(mainAxisSize: MainAxisSize.min, children: [
        MeayarRadioGroup<String>(
            label: 'Kind', isMandatory: true, choices: choices, groupValue: 'a', onChanged: (_) {}),
        MeayarLink(label: 'Terms', size: MeayarLinkSize.sm, onPressed: () => opened++),
        const MeayarLink(label: 'Off', onPressed: null),
      ]),
    );
    expect(find.bySemanticsLabel('Kind, required'), findsOneWidget);
    expect(tester.getSemantics(find.text('Terms')),
        isSemantics(label: 'Terms', isLink: true, hasTapAction: true));
    expect(tester.getSemantics(find.text('Off')),
        isSemantics(isLink: true, hasEnabledState: true, isEnabled: false));
    // 48px target around a 20px line.
    await tester.tapAt(tester.getCenter(find.text('Terms')) + const Offset(0, 22));
    expect(opened, 1);
    handle.dispose();
  });

  testWidgets('language switcher picks another language', (tester) async {
    final handle = tester.ensureSemantics();
    final picked = <String>[];
    await pump(tester, MeayarLanguageSwitcher(value: 'en', iconOnly: true, onChanged: picked.add));
    final button = find.bySemanticsLabel('Language: English');
    expect(tester.getSize(find.byType(MeayarLanguageSwitcher)).height, 48);

    await tester.tap(button);
    await tester.pumpAndSettle();
    await tester.tap(find.text('English'));
    await tester.pumpAndSettle();
    expect(picked, isEmpty);

    await tester.tap(button);
    await tester.pumpAndSettle();
    await tester.tap(find.text('العربية'));
    await tester.pumpAndSettle();
    expect(picked, ['ar']);
    handle.dispose();
  });
}
