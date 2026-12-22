/// Digits used to display numbers in calendar, date field, pagination and stepper.
enum MeayarNumberingSystem {
  /// 0123456789 (default).
  latin,

  /// Arabic-Indic digits ٠١٢٣٤٥٦٧٨٩.
  arabicIndic;

  /// Returns [text] with its ASCII digits written in this system.
  String format(String text) => this == latin
      ? text
      : text.replaceAllMapped(
          RegExp('[0-9]'),
          (m) => String.fromCharCode(m[0]!.codeUnitAt(0) - 0x30 + 0x660),
        );
}
