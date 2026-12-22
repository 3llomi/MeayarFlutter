// Deprecated aliases are exercised on purpose.
// ignore_for_file: deprecated_member_use_from_same_package
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meayar_flutter/meayar.dart';

Future<void> pump(WidgetTester tester, Widget child) => tester.pumpWidget(
      MaterialApp(
        theme: MeayarTheme.createThemeData(),
        home: Scaffold(body: child),
      ),
    );

void main() {
  testWidgets('text field validates, saves and resets inside a Form', (tester) async {
    final form = GlobalKey<FormState>();
    String? saved;
    await pump(
      tester,
      Form(
        key: form,
        child: MeayarTextField(
          initialValue: 'ab',
          validator: (v) => v!.length < 3 ? 'too short' : null,
          onSaved: (v) => saved = v,
        ),
      ),
    );
    expect(form.currentState!.validate(), isFalse);
    await tester.pump();
    expect(find.text('too short'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'abcd');
    expect(form.currentState!.validate(), isTrue);
    form.currentState!.save();
    await tester.pump();
    expect(saved, 'abcd');
    expect(find.text('too short'), findsNothing);

    form.currentState!.reset();
    await tester.pump();
    expect(find.text('ab'), findsOneWidget);
    expect(form.currentState!.validate(), isFalse);
  });

  testWidgets('text field revalidates while typing', (tester) async {
    await pump(
      tester,
      Form(
        autovalidateMode: AutovalidateMode.onUserInteraction,
        child: MeayarTextField(validator: (v) => v!.length < 3 ? 'too short' : null),
      ),
    );
    await tester.enterText(find.byType(TextField), 'a');
    await tester.pump();
    expect(find.text('too short'), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'abc');
    await tester.pump();
    expect(find.text('too short'), findsNothing);
  });

  testWidgets('select validates the chosen item', (tester) async {
    final form = GlobalKey<FormState>();
    String? selected;
    String? saved;
    await pump(
      tester,
      Form(
        key: form,
        child: StatefulBuilder(
          builder: (context, setState) => MeayarSelect<String>(
            items: const ['one', 'two'],
            selectedItem: selected,
            onItemSelected: (v) => setState(() => selected = v),
            itemLabel: (v) => v,
            placeholder: 'pick',
            validator: (v) => v == null ? 'required' : null,
            onSaved: (v) => saved = v,
          ),
        ),
      ),
    );
    expect(form.currentState!.validate(), isFalse);
    await tester.pump();
    expect(find.text('required'), findsOneWidget);

    await tester.tap(find.text('pick'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('two'));
    await tester.pumpAndSettle();
    expect(form.currentState!.validate(), isTrue);
    form.currentState!.save();
    expect(saved, 'two');
  });

  group('MeayarToast.show', () {
    late BuildContext context;
    Future<void> host(WidgetTester tester) => pump(
          tester,
          Builder(builder: (c) {
            context = c;
            return const SizedBox.expand();
          }),
        );
    Future<void> wait(WidgetTester tester, int seconds) async {
      await tester.pump(Duration(seconds: seconds));
      await tester.pumpAndSettle();
    }

    testWidgets('error then success: success expires, error stays', (tester) async {
      await host(tester);
      var closed = 0;
      MeayarToast.show(context, title: 'failed', type: MeayarToastType.error, onClose: () => closed++);
      MeayarToast.show(context, title: 'saved');
      await tester.pumpAndSettle();
      expect(find.text('saved'), findsOneWidget);
      expect(find.text('failed'), findsNothing);

      await wait(tester, 6);
      expect(find.text('saved'), findsNothing);
      expect(find.text('failed'), findsOneWidget);
      await wait(tester, 60);
      expect(find.text('failed'), findsOneWidget);

      await tester.tap(find.byIcon(MeayarIcons.close));
      await tester.pumpAndSettle();
      expect(find.text('failed'), findsNothing);
      expect(closed, 1);
    });

    testWidgets('error then error: closing the newest reveals the older', (tester) async {
      await host(tester);
      MeayarToast.show(context, title: 'first', type: MeayarToastType.error);
      MeayarToast.show(context, title: 'second', type: MeayarToastType.error);
      await tester.pumpAndSettle();
      expect(find.text('first'), findsNothing);

      await tester.tap(find.byIcon(MeayarIcons.close));
      await tester.pumpAndSettle();
      expect(find.text('second'), findsNothing);
      expect(find.text('first'), findsOneWidget);
    });

    testWidgets('a covered toast restarts its full duration', (tester) async {
      await host(tester);
      MeayarToast.show(context, title: 'old');
      await wait(tester, 4);
      final dismissNew = MeayarToast.show(context, title: 'new');
      await wait(tester, 4);
      dismissNew();
      await tester.pumpAndSettle();
      await wait(tester, 4);
      expect(find.text('old'), findsOneWidget);
      await wait(tester, 2);
      expect(find.text('old'), findsNothing);
    });
  });

  testWidgets('deprecated names still work', (tester) async {
    var calls = 0;
    void call() => calls++;
    await pump(
      tester,
      ListView(
        children: [
          MeayarAlert(title: 't', description: 'd', onDismiss: call),
          MeayarSnackbarWidget(message: 'm', actionLabel: 'act', onActionClick: call),
          MeayarEmptyState(title: 't', description: 'd', actionText: 'go', onActionClick: call),
        ],
      ),
    );
    await tester.tap(find.byIcon(MeayarIcons.close));
    await tester.tap(find.text('act'));
    await tester.tap(find.text('go'));
    expect(calls, 3);
  });
}
