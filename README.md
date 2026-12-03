# MEAYAR (معيار) — Flutter Design System

**A unified, accessible, and refined design system for every service — inspired by the Syrian visual identity.**

[![Platform](https://img.shields.io/badge/Platform-Flutter%20%7C%20Android%20%7C%20iOS-blue.svg)](https://flutter.dev)
[![Material 3](https://img.shields.io/badge/Material%203-Ready-green.svg)](https://m3.material.io)
[![Docs](https://img.shields.io/badge/Docs-meayar.sy-094239.svg)](https://meayar.sy)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

![MEAYAR Flutter Design System](etc/thumbnail.png)

**MEAYAR (معيار)** is a production-grade, reusable **Flutter package** for Android and iOS, featuring **36+ RTL-first components**, Light & Dark Syrian visual identity themes, and Gregorian/Hijri date pickers.

📖 **Full Documentation & Design Guidelines:** [meayar.sy](https://meayar.sy)

---

## 🌟 Key Highlights

* **Pure Flutter-First Components**: Idiomatic `StatelessWidget` and `StatefulWidget` implementations with zero bloat.
* **Dual Compatibility (Zero Migration Effort)**:
  * When using `MeayarTheme.createThemeData()`, standard Flutter Material 3 widgets (`ElevatedButton`, `FilledButton`, `TextFormField`, `Card`, `AppBar`, `NavigationBar`, `Switch`, etc.) automatically inherit Syrian brand colors (Pine Green `#094239`, Syrian Gold, etc.), typography, and shapes.
  * Dedicated `Meayar*` components provide strict adherence to the MEAYAR design system specifications.
* **First-Class RTL & Arabic Typography**: Built-in Arabic typography scale and full directional awareness (`EdgeInsetsDirectional`, `AlignmentDirectional`).
* **Dual Calendar Engine (Gregorian + Islamic Hijri)**: Standalone pure-Dart calendar supporting both Syrian Gregorian and Islamic Hijri (هجري) dates with Levant Arabic month names.
* **Interactive Showcase & Sample Portals**: Includes a live interactive catalog (`example/`), plus complete simulated public service portals (Ministry of Health & National Single Sign-On).

---

## 📸 Screenshots

| | | | |
| :---: | :---: | :---: | :---: |
| <img src="etc/screenshots/screenshot_1.png" width="200" alt="MEAYAR Screenshot 1" /> | <img src="etc/screenshots/screenshot_2.png" width="200" alt="MEAYAR Screenshot 2" /> | <img src="etc/screenshots/screenshot_3.png" width="200" alt="MEAYAR Screenshot 3" /> | <img src="etc/screenshots/screenshot_4.png" width="200" alt="MEAYAR Screenshot 4" /> |
| <img src="etc/screenshots/screenshot_5.png" width="200" alt="MEAYAR Screenshot 5" /> | <img src="etc/screenshots/screenshot_6.png" width="200" alt="MEAYAR Screenshot 6" /> | <img src="etc/screenshots/screenshot_7.png" width="200" alt="MEAYAR Screenshot 7" /> | <img src="etc/screenshots/screenshot_8.png" width="200" alt="MEAYAR Screenshot 8" /> |

---

## 📦 Installation

Add `meayar_flutter` to your `pubspec.yaml`:

```bash
flutter pub add meayar_flutter
```

---

## 🚀 Quick Start

MEAYAR supports two ways of integration — you can use either one or combine both:

### 1. Theme Your Existing Material App (`MeayarTheme`)

Keep using standard Flutter Material 3 widgets (`FilledButton`, `OutlinedButton`, `TextField`, `Card`, `AppBar`, `NavigationBar`, `Switch`, etc.) and let `MeayarTheme.createThemeData()` automatically style them with MEAYAR's colors, typography, and shapes:

```dart
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:meayar_flutter/meayar.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'بوابة الخدمات الرقمية',
      locale: const Locale('ar', 'SY'),
      supportedLocales: const [Locale('ar', 'SY'), Locale('en', 'US')],
      localizationsDelegates: const [
        MeayarLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],

      // Automatic Material 3 theme bridging to MEAYAR tokens
      theme: MeayarTheme.createThemeData(brightness: Brightness.light),
      darkTheme: MeayarTheme.createThemeData(brightness: Brightness.dark),
      themeMode: ThemeMode.system,

      home: const HomeScreen(),
    );
  }
}
```

You can also wrap any widget subtree directly with `MeayarTheme` (for example, inside `MaterialApp.builder` or around a specific feature) to provide or override `MeayarThemeData`:

```dart
MeayarTheme(
  data: MeayarThemeData.light, // or MeayarThemeData.dark / custom copy
  child: Directionality(
    textDirection: TextDirection.rtl,
    child: child!,
  ),
)
```

### 2. Use Dedicated `Meayar*` Components Directly

For full access to MEAYAR-specific components (such as `MeayarButton`, `MeayarTextField`, `MeayarCalendar`, `MeayarServiceCard`, `MeayarOtpInput`, etc.), drop them anywhere in your widget tree. They automatically read `MeayarTheme.of(context)` and fall back to Light/Dark defaults based on system brightness even if you haven't wrapped your app in `MeayarTheme`:

```dart
Column(
  children: [
    MeayarTextField(
      label: 'الرقم الوطني',
      isMandatory: true,
      placeholder: '01234567890',
      forceLtrContent: true,
    ),
    const SizedBox(height: 16),
    MeayarButton(
      text: 'حفظ ومتابعة',
      variant: MeayarButtonVariant.primary,
      onPressed: () {},
    ),
  ],
)
```

---

## 🎨 Component Showcase

For the complete interactive component reference and design tokens, visit **[meayar.sy](https://meayar.sy)**.

### 1. Buttons (`MeayarButton` & `MeayarSegmentedButton`)
```dart
MeayarButton(
  text: 'حفظ ومتابعة',
  onPressed: () {},
  variant: MeayarButtonVariant.primary, // primary, secondary, outlined, ghost, destructive
  size: MeayarButtonSize.md,             // xl, lg, md, sm, xs
  loading: false,
  leading: const Icon(MeayarIcons.check),
);

MeayarSegmentedButton(
  items: const [
    MeayarButtonGroupItem(title: 'يومي'),
    MeayarButtonGroupItem(title: 'أسبوعي'),
    MeayarButtonGroupItem(title: 'شهري'),
  ],
  selectedIndex: 0,
  onItemSelected: (index) {},
);
```

### 2. Form Inputs (`MeayarTextField`, `MeayarSelect`, `MeayarOtpInput`)
```dart
// Text Field with Mandatory Indicator & LTR support for numbers
MeayarTextField(
  label: 'الرقم الوطني',
  isMandatory: true,
  placeholder: '01234567890',
  forceLtrContent: true, // Guarantees numeric inputs flow LTR cleanly inside RTL apps
  leading: const Icon(MeayarIcons.lock),
  onChanged: (val) {},
);

// Select Menu (Mobile BottomSheet Selection)
MeayarSelect<String>(
  label: 'المحافظة',
  items: const ['دمشق', 'حلب', 'حمص', 'اللاذقية'],
  selectedItem: 'دمشق',
  itemLabel: (city) => city,
  onItemSelected: (city) {},
);

// OTP Verification Input
MeayarOtpInput(
  length: 4,
  onCompleted: (code) => print('Verified: $code'),
);
```

### 3. Date Picker & Calendar (Gregorian + Hijri)
```dart
// Text input trigger + Modal Dialog Calendar
MeayarDatePicker(
  label: 'تاريخ الميلاد (هجري)',
  selectedDate: DateTime.now(),
  calendarType: MeayarCalendarType.hijri, // .gregorian or .hijri
  onDateSelected: (newDate) {},
);

// Inline Calendar View
MeayarCalendar(
  selectedDate: DateTime.now(),
  calendarType: MeayarCalendarType.gregorian,
  onDateSelected: (newDate) {},
);
```

### 4. Public Service & Portal Modules
```dart
// Syrian State Identity Header Banner
const MeayarOfficialBanner();

// Accessibility Toolbar for public portals
MeayarAccessibilityToolbar(
  onFontScaleDecrease: () {},
  onFontScaleReset: () {},
  onFontScaleIncrease: () {},
  isHighContrast: false,
  onToggleHighContrast: (enabled) {},
);

// Syrian E-Government Service Card
MeayarServiceCard(
  title: 'حجز موعد عيادة تخصصية',
  description: 'خدمة تتيح للمواطنين حجز المواعيد الطبية في المراكز الصحية.',
  tagText: 'خدمة فورية',
  tagColor: MeayarTagColor.green,
  metaList: const [
    MeayarServiceMeta(icon: MeayarIcons.clock, label: 'المدة', value: 'فوري'),
    MeayarServiceMeta(icon: MeayarIcons.building, label: 'الرسوم', value: 'مجانية'),
  ],
  onStartService: () {},
);
```

---

## 🧪 Testing & Verification

Run the full test suite:

```bash
flutter test
```

Run static analysis:

```bash
flutter analyze
```

---

## 📱 Running the Interactive Catalog

To launch the interactive showcase on a connected device, simulator, or desktop:

```bash
cd example
flutter run
```

---

## 📄 License

This project is licensed under the [MIT License](LICENSE).
