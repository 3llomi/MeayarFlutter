import 'package:flutter/widgets.dart';

extension ExampleTr on BuildContext {
  /// [ar] or [en], following the app's locale.
  String tr(String ar, String en) =>
      Localizations.localeOf(this).languageCode == 'en' ? en : ar;
}
