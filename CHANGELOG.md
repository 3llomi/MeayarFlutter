# Changelog

## Unreleased

### Fixed

* `MeayarTabs` scrolls instead of breaking a word when equal widths cannot fit.
* References such as `#94821` and sizes such as `10 MB` keep their order in Arabic alerts, snackbars, toasts and file upload texts.

### Behaviour changes

* **Breaking:** requires Flutter 3.47 or newer (Dart 3.13).
* **Breaking:** the library now uses [`material_ui`](https://pub.dev/packages/material_ui) instead of `package:flutter/material.dart`. Apps should migrate too: `dart fix --apply --code=migrate_design_widgets`, then set `localizationsDelegates` to `[MeayarLocalizations.delegate, ...GlobalMaterialLocalizations.delegates]` from `material_ui`. Apps still on `flutter/material.dart` get a `ThemeData` type error from `MeayarTheme.createThemeData`, and library widgets do not see their `Theme`, `Scaffold` or localizations. See the [migration guide](https://docs.flutter.dev/release/breaking-changes/material-ui-and-cupertino-ui).
* Some displayed Hijri dates change by a day or two: Umm al-Qura is now used for AH 1300-1600.
* `customWeekdayLabels` are ordered Sunday to Saturday and stay on their day. Lists written in display order must be reordered.
* Apps that do not list `ar` in `supportedLocales` resolve to English and now get English texts.
* Text parameters that had Arabic default values are now nullable (`String?`).
* `MeayarOtpInput.boxSize` is now `double?`.
* A dialog `content` widget whose `build` returns `Expanded` or `Flexible` now throws.
* Controls have at least a 48px high touch area, so some layouts grow slightly.
* `createThemeData(meayarData: MeayarThemeData.dark)` now returns a dark `ThemeData`.

### Added

* `MeayarTypography` has all 36 official text styles (17 new, such as `headingXlRegular` and `textLgBold`) and a `scale` option for the official tablet and desktop sizes.
* `validator` and `onSaved` on `MeayarTextField` and `MeayarSelect`; both work inside a `Form`.
* `MeayarToast.show`: stacked toasts, newest on top. 5 s by default; errors stay until closed.
* `MeayarHighContrast` wrapper. Apps wrap themselves; the accessibility toolbar only reports the toggle.
* `MeayarFormFieldWrapper` is exported.
* `hijriConverter`, `numberingSystem` (Latin default, Arabic-Indic opt-in) and `dateFormatter` options.
* `copyWith` on `MeayarLocalizations`, `MeayarColors`, `MeayarTypography` and `MeayarShapes`.
* Optional text and screen reader label parameters on several components.
* `MeayarCheckboxGroup` and `MeayarRadioGroup` over a list of `MeayarChoice`s, with helper and error text, `validator` and `onSaved`.
* `MeayarLink` and `MeayarLanguageSwitcher`.
* `isError` on `MeayarCheckbox` and `MeayarRadio`; `MeayarLocalizations.languageLabel`; `MeayarIcons.externalLink` and `MeayarIcons.language`.

### Deprecated (old names still work)

* `confirmButtonText`/`cancelButtonText` (use `confirmText`/`cancelText`), `onPageSelected` (`onPageChanged`), `MeayarTooltip.text` (`message`).
* `onDismiss`/`onDismissClick` (`onClose`), `onActionClick` (`onAction`), `onSecondaryActionClick` (`onSecondaryAction`), `onLogoutClick` (`onLogout`), `onNavigationClick` (`onNavigationPressed`).
* `style` (`variant`) on alert, tabs and snackbar.

### Localization

* Built-in component texts come from `MeayarLocalizations`, so English apps no longer show Arabic defaults. Other non-Arabic locales still get Arabic.
* The official banner follows the app language.
* The upload area no longer promises drag and drop.

### Dates and input

* Calendar and date picker follow the app locale instead of the device language.
* OTP input accepts Arabic-Indic and Persian digits.
* Bare `ar` shows Levantine month names.
* The Hijri date field shows a هـ / AH marker.

### Right-to-left

* Back and logout arrows point the right way.
* `99+`, `+12%`, file sizes and `A-` / `A+` are no longer reordered.
* Left-to-right fields (phone, email and similar) show the `leading` widget on the left, beside the text.
* Table headers follow their column alignment.

### Layout

* Fixed overflows on narrow screens, large text and landscape, including in the example app.
* Pagination uses 40px buttons in 48px touch slots and drops labels, then neighbour pages, then numbers on narrow widths.
* Dialogs use a 16px inset and scroll on short screens; the date picker keeps its buttons pinned.
* Long button labels take two lines, then an ellipsis. OTP boxes are 48x56 and shrink to fit.

### Theme

* Readable placeholders and stronger contrast for stepper titles, tags, switch and slider tracks.
* Dark snackbar and alert colours fixed; rating stars use the official yellow (#FFA800).
* `MeayarTypography(fontFamily:)` applies to every style not passed explicitly.

### Accessibility

* Screen reader names and states across controls, fields, navigation and feedback components.
* Keyboard access with the official focus ring; the modal drawer traps focus and closes on Escape.
* Skeletons stop pulsing under reduced motion; OTP offers one-time-code autofill.

### Example app

* All example texts follow the ar/en toggle, including date pickers and the calendar.

### Tests

* Behaviour tests (RTL and LTR) for components that had none or few: button groups, slider, breadcrumbs, accordion, tabs, dividers, cards, tags, indicators, rating, controls and snackbars.

## 1.0.0

* Initial release of MEAYAR Flutter Design System.
* Comprehensive suite of 36+ accessible RTL-first Syrian visual identity components.
* Full Gregorian and Islamic Hijri calendar pickers with dynamic locale formatting.
* Design system foundations: Light and Dark color tokens, Qomra typography, and theme extensions.
* Included interactive example catalog app.
