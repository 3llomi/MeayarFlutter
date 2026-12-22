import 'package:flutter/widgets.dart';

/// The official "Syria icons" from https://meayar.sy/icons: the emblem, the
/// flag and one landmark per governorate, each in a line and a `Fill` variant.
///
/// Use them like any icon: `Icon(MeayarSyriaIcons.damascus)`. Size and color
/// come from [IconTheme]; pass `semanticLabel` when the icon carries meaning.
///
/// [logo] and [flag] are for official identity, not decoration.
class MeayarSyriaIcons {
  const MeayarSyriaIcons._();

  /// The official emblem (the eagle). For official identity, not decoration.
  static const IconData logo = IconData(
    0xe000,
    fontFamily: _family,
    fontPackage: _package,
  );

  /// The official emblem (the eagle), filled. For official identity, not decoration.
  static const IconData logoFill = IconData(
    0xe001,
    fontFamily: _family,
    fontPackage: _package,
  );

  /// The national flag. For official identity, not decoration. Drawn in one colour: the white band is transparent.
  static const IconData flag = IconData(
    0xe002,
    fontFamily: _family,
    fontPackage: _package,
  );

  /// The national flag, filled. For official identity, not decoration.
  static const IconData flagFill = IconData(
    0xe003,
    fontFamily: _family,
    fontPackage: _package,
  );

  /// Damascus.
  static const IconData damascus = IconData(
    0xe004,
    fontFamily: _family,
    fontPackage: _package,
  );

  /// Damascus, filled.
  static const IconData damascusFill = IconData(
    0xe005,
    fontFamily: _family,
    fontPackage: _package,
  );

  /// Rif Dimashq.
  static const IconData rifDimashq = IconData(
    0xe006,
    fontFamily: _family,
    fontPackage: _package,
  );

  /// Rif Dimashq, filled.
  static const IconData rifDimashqFill = IconData(
    0xe007,
    fontFamily: _family,
    fontPackage: _package,
  );

  /// Aleppo.
  static const IconData aleppo = IconData(
    0xe008,
    fontFamily: _family,
    fontPackage: _package,
  );

  /// Aleppo, filled.
  static const IconData aleppoFill = IconData(
    0xe009,
    fontFamily: _family,
    fontPackage: _package,
  );

  /// Homs.
  static const IconData homs = IconData(
    0xe00a,
    fontFamily: _family,
    fontPackage: _package,
  );

  /// Homs, filled.
  static const IconData homsFill = IconData(
    0xe00b,
    fontFamily: _family,
    fontPackage: _package,
  );

  /// Hama.
  static const IconData hama = IconData(
    0xe00c,
    fontFamily: _family,
    fontPackage: _package,
  );

  /// Hama, filled.
  static const IconData hamaFill = IconData(
    0xe00d,
    fontFamily: _family,
    fontPackage: _package,
  );

  /// Latakia.
  static const IconData latakia = IconData(
    0xe00e,
    fontFamily: _family,
    fontPackage: _package,
  );

  /// Latakia, filled.
  static const IconData latakiaFill = IconData(
    0xe00f,
    fontFamily: _family,
    fontPackage: _package,
  );

  /// Tartus.
  static const IconData tartus = IconData(
    0xe010,
    fontFamily: _family,
    fontPackage: _package,
  );

  /// Tartus, filled.
  static const IconData tartusFill = IconData(
    0xe011,
    fontFamily: _family,
    fontPackage: _package,
  );

  /// Idlib.
  static const IconData idlib = IconData(
    0xe012,
    fontFamily: _family,
    fontPackage: _package,
  );

  /// Idlib, filled.
  static const IconData idlibFill = IconData(
    0xe013,
    fontFamily: _family,
    fontPackage: _package,
  );

  /// Al-Raqqah.
  static const IconData alRaqqah = IconData(
    0xe014,
    fontFamily: _family,
    fontPackage: _package,
  );

  /// Al-Raqqah, filled.
  static const IconData alRaqqahFill = IconData(
    0xe015,
    fontFamily: _family,
    fontPackage: _package,
  );

  /// Deir ez-Zor.
  static const IconData deirEzZor = IconData(
    0xe016,
    fontFamily: _family,
    fontPackage: _package,
  );

  /// Deir ez-Zor, filled.
  static const IconData deirEzZorFill = IconData(
    0xe017,
    fontFamily: _family,
    fontPackage: _package,
  );

  /// Al-Hasakah.
  static const IconData alHasakah = IconData(
    0xe018,
    fontFamily: _family,
    fontPackage: _package,
  );

  /// Al-Hasakah, filled.
  static const IconData alHasakahFill = IconData(
    0xe019,
    fontFamily: _family,
    fontPackage: _package,
  );

  /// Daraa.
  static const IconData daraa = IconData(
    0xe01a,
    fontFamily: _family,
    fontPackage: _package,
  );

  /// Daraa, filled.
  static const IconData daraaFill = IconData(
    0xe01b,
    fontFamily: _family,
    fontPackage: _package,
  );

  /// Al-Suwayda.
  static const IconData alSuwayda = IconData(
    0xe01c,
    fontFamily: _family,
    fontPackage: _package,
  );

  /// Al-Suwayda, filled.
  static const IconData alSuwaydaFill = IconData(
    0xe01d,
    fontFamily: _family,
    fontPackage: _package,
  );

  /// Al-Quneitra.
  static const IconData alQuneitra = IconData(
    0xe01e,
    fontFamily: _family,
    fontPackage: _package,
  );

  /// Al-Quneitra, filled.
  static const IconData alQuneitraFill = IconData(
    0xe01f,
    fontFamily: _family,
    fontPackage: _package,
  );

  static const String _family = 'MeayarSyriaIcons';
  static const String _package = 'meayar_flutter';
}
