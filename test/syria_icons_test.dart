import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:meayar_flutter/meayar.dart';

const icons = [
  MeayarSyriaIcons.logo,
  MeayarSyriaIcons.logoFill,
  MeayarSyriaIcons.flag,
  MeayarSyriaIcons.flagFill,
  MeayarSyriaIcons.damascus,
  MeayarSyriaIcons.damascusFill,
  MeayarSyriaIcons.rifDimashq,
  MeayarSyriaIcons.rifDimashqFill,
  MeayarSyriaIcons.aleppo,
  MeayarSyriaIcons.aleppoFill,
  MeayarSyriaIcons.homs,
  MeayarSyriaIcons.homsFill,
  MeayarSyriaIcons.hama,
  MeayarSyriaIcons.hamaFill,
  MeayarSyriaIcons.latakia,
  MeayarSyriaIcons.latakiaFill,
  MeayarSyriaIcons.tartus,
  MeayarSyriaIcons.tartusFill,
  MeayarSyriaIcons.idlib,
  MeayarSyriaIcons.idlibFill,
  MeayarSyriaIcons.alRaqqah,
  MeayarSyriaIcons.alRaqqahFill,
  MeayarSyriaIcons.deirEzZor,
  MeayarSyriaIcons.deirEzZorFill,
  MeayarSyriaIcons.alHasakah,
  MeayarSyriaIcons.alHasakahFill,
  MeayarSyriaIcons.daraa,
  MeayarSyriaIcons.daraaFill,
  MeayarSyriaIcons.alSuwayda,
  MeayarSyriaIcons.alSuwaydaFill,
  MeayarSyriaIcons.alQuneitra,
  MeayarSyriaIcons.alQuneitraFill,
];

void main() {
  setUpAll(() async {
    final font = File('assets/fonts/meayar_syria_icons.otf').readAsBytesSync();
    await (FontLoader(
      'packages/meayar_flutter/MeayarSyriaIcons',
    )..addFont(Future.value(ByteData.sublistView(font)))).load();
  });

  testWidgets('every icon draws its own glyph in the IconTheme color', (
    tester,
  ) async {
    final drawn = <String>{};
    for (final icon in icons) {
      await tester.pumpWidget(
        Directionality(
          textDirection: TextDirection.rtl,
          child: Center(
            child: RepaintBoundary(
              child: IconTheme(
                data: const IconThemeData(size: 48, color: Color(0xFFFF0000)),
                child: Icon(icon),
              ),
            ),
          ),
        ),
      );
      await tester.runAsync(() async {
        final image = await tester
            .renderObject<RenderRepaintBoundary>(find.byType(RepaintBoundary))
            .toImage();
        final rgba = (await image.toByteData(
          format: ui.ImageByteFormat.rawStraightRgba,
        ))!.buffer.asUint8List();
        var inked = 0;
        for (var i = 0; i < rgba.length; i += 4) {
          if (rgba[i + 3] < 255) continue;
          inked++;
          expect(rgba.sublist(i, i + 3), [255, 0, 0]);
        }
        // A missing glyph draws nothing or a solid box.
        expect(inked, inExclusiveRange(0, rgba.length ~/ 5));
        // The logo and flag have identical Line and Fill artwork at source.
        drawn.add(String.fromCharCodes(rgba));
        image.dispose();
      });
    }
    expect(drawn.length, icons.length - 2);
  });
}
