import 'package:material_ui/material_ui.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meayar_flutter/meayar.dart';

Widget app(Widget child, {TextDirection direction = TextDirection.rtl}) => MaterialApp(
      theme: MeayarTheme.createThemeData(brightness: Brightness.light),
      home: Directionality(textDirection: direction, child: Scaffold(body: child)),
    );

TextDirection directionOf(WidgetTester tester, String text) => tester
    .renderObject<RenderParagraph>(find.descendant(of: find.text(text), matching: find.byType(RichText)))
    .textDirection;

void main() {
  testWidgets('back button uses the self-mirroring back arrow in RTL', (tester) async {
    await tester.pumpWidget(app(MeayarTopAppBar(title: 't', onNavigationClick: () {})));
    expect(tester.widget<Icon>(find.byType(Icon)).icon, MeayarIcons.arrowBack);
  });

  testWidgets('counters, deltas and file sizes keep their order in RTL', (tester) async {
    await tester.pumpWidget(app(Column(children: [
      const MeayarBadge(count: 120),
      const MeayarStatCard(title: 's', value: '1', delta: '+12%'),
      MeayarFileUpload(
        files: const [MeayarFileItem(id: '1', name: 'a.pdf', sizeString: '2.4 MB')],
        onSelectFiles: () {},
        onRemoveFile: (_) {},
      ),
    ])));
    for (final text in ['99+', '+12%', '2.4 MB']) {
      expect(directionOf(tester, text), TextDirection.ltr, reason: text);
    }
  });

  testWidgets('Arabic delta stays right-to-left', (tester) async {
    await tester.pumpWidget(app(const MeayarStatCard(title: 's', value: '1', delta: 'ارتفاع كبير')));
    expect(directionOf(tester, 'ارتفاع كبير'), TextDirection.rtl);
  });

  testWidgets('bottom-nav 99+ badge stays on one line', (tester) async {
    await tester.pumpWidget(app(MeayarNavigationBar(
      selectedIndex: 0,
      onItemSelected: (_) {},
      items: const [
        MeayarNavigationItem(icon: Icons.home, title: 'a', badgeCount: 120),
        MeayarNavigationItem(icon: Icons.person, title: 'b'),
      ],
    )));
    final paragraph = tester.renderObject<RenderParagraph>(
        find.descendant(of: find.text('99+'), matching: find.byType(RichText)));
    final boxes = paragraph.getBoxesForSelection(const TextSelection(baseOffset: 0, extentOffset: 3));
    expect(boxes.map((b) => b.top).toSet(), hasLength(1));
    expect(paragraph.textDirection, TextDirection.ltr);
    final badge = find.ancestor(of: find.text('99+'), matching: find.byType(Container)).first;
    expect(tester.getSize(badge).width, inInclusiveRange(16, 48));
  });

  testWidgets('table header follows the column alignment', (tester) async {
    await tester.pumpWidget(app(MeayarTable<int>(
      items: const [1],
      columns: [
        MeayarColumn(title: 'H', alignment: AlignmentDirectional.centerEnd, cellBuilder: (_) => const Text('cell')),
      ],
    )));
    expect(tester.getTopLeft(find.text('H')).dx, tester.getTopLeft(find.text('cell')).dx);
  });

  for (final (name, field) in [
    ('forceLtrContent', const MeayarTextField(forceLtrContent: true, leading: Icon(Icons.phone), trailing: Icon(Icons.search))),
    ('email keyboard', const MeayarTextField(keyboardType: TextInputType.emailAddress, leading: Icon(Icons.phone), trailing: Icon(Icons.search))),
  ]) {
    testWidgets('$name puts the leading icon on the left in RTL', (tester) async {
      await tester.pumpWidget(app(field));
      final input = tester.getRect(find.byType(EditableText));
      expect(tester.getCenter(find.byIcon(Icons.phone)).dx, lessThan(input.left));
      expect(tester.getCenter(find.byIcon(Icons.search)).dx, greaterThan(input.right));
      expect(tester.widget<EditableText>(find.byType(EditableText)).textDirection ?? Directionality.of(tester.element(find.byType(EditableText))), TextDirection.ltr);
    });
  }

  testWidgets('ordinary field keeps the leading icon on the right in RTL', (tester) async {
    await tester.pumpWidget(app(const MeayarTextField(leading: Icon(Icons.phone))));
    expect(tester.getCenter(find.byIcon(Icons.phone)).dx, greaterThan(tester.getRect(find.byType(EditableText)).right));
  });

  for (final direction in TextDirection.values) {
    testWidgets('logout icon is mirrored only in RTL ($direction)', (tester) async {
      await tester.pumpWidget(app(
        MeayarDrawer(items: const [], onItemSelected: (_) {}, onLogoutClick: () {}),
        direction: direction,
      ));
      final flip = tester.widget<Transform>(
          find.ancestor(of: find.byIcon(MeayarIcons.logOut), matching: find.byType(Transform)).first);
      expect(flip.transform.entry(0, 0), direction == TextDirection.rtl ? -1 : 1);
    });
  }

  testWidgets('references and sizes are isolated inside Arabic text', (tester) async {
    await tester.pumpWidget(app(const MeayarSnackbarWidget(message: 'رقم #94821 بحد (10 MB)')));
    expect(find.text('رقم \u2066#94821\u2069 بحد (\u206610 MB\u2069)'), findsOneWidget);
  });
}
