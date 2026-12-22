import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// Centralized localization for MEAYAR (معيار) Design System components.
@immutable
class MeayarLocalizations {
  const MeayarLocalizations({
    required this.locale,
    required this.tableEmptyMessage,
    required this.paginationPrevious,
    required this.paginationNext,
    required this.dialogConfirm,
    required this.dialogCancel,
    required this.selectPlaceholder,
    required this.datePickerSelectDateGregorian,
    required this.datePickerSelectDateHijri,
    required this.datePickerPlaceholder,
    this.previousMonthTooltip = 'الشهر السابق',
    this.nextMonthTooltip = 'الشهر التالي',
    required this.fileUploadDropzoneTitle,
    required this.fileUploadDefaultHint,
    required this.fileUploadFailed,
    required this.cardStartService,
    required this.cardViewDetails,
    required this.cookieConsentTitle,
    required this.cookieConsentDescription,
    required this.cookieConsentAccept,
    required this.cookieConsentCustomize,
    required this.cookieConsentDecline,
    required this.cookieConsentSave,
    required this.cookieConsentNecessaryTitle,
    required this.cookieConsentAnalyticsTitle,
    required this.cookieConsentPreferencesTitle,
    required this.officialBannerTitle,
    required this.officialBannerSubtitle,
    required this.drawerHeaderTitle,
    required this.drawerHeaderSubtitle,
    required this.drawerFooterText,
    required this.drawerLogout,
    this.a11yToolbarLabel = 'إمكانية الوصول:',
    this.a11yDecreaseFont = 'تصغير الخط',
    this.a11yDefaultFont = 'الخط الافتراضي',
    this.a11yIncreaseFont = 'تكبير الخط',
    this.a11yHighContrast = 'تباين عالٍ',
    this.documentDownload = 'تحميل',
    this.feedbackQuestion = 'هل كانت هذه الصفحة مفيدة؟',
    this.feedbackThanks = 'شكراً لمشاركتنا رأيك القيّم لتحسين خدماتنا!',
    this.feedbackYes = 'نعم 👍',
    this.feedbackNo = 'لا',
    this.backTooltip = 'رجوع',
    this.drawerNationalId = 'الرقم الوطني',
  });

  final Locale locale;

  // Table
  final String tableEmptyMessage;

  // Pagination
  final String paginationPrevious;
  final String paginationNext;

  // Dialog
  final String dialogConfirm;
  final String dialogCancel;

  // Select
  final String selectPlaceholder;

  // Date Picker
  final String datePickerSelectDateGregorian;
  final String datePickerSelectDateHijri;
  final String datePickerPlaceholder;

  /// Tooltips of the calendar month arrows.
  final String previousMonthTooltip;
  final String nextMonthTooltip;

  // File Upload
  final String fileUploadDropzoneTitle;
  final String fileUploadDefaultHint;
  final String fileUploadFailed;

  // Card / Portal
  final String cardStartService;
  final String cardViewDetails;

  // Cookie Consent
  final String cookieConsentTitle;
  final String cookieConsentDescription;
  final String cookieConsentAccept;
  final String cookieConsentCustomize;
  final String cookieConsentDecline;
  final String cookieConsentSave;
  final String cookieConsentNecessaryTitle;
  final String cookieConsentAnalyticsTitle;
  final String cookieConsentPreferencesTitle;

  // Official Banner
  final String officialBannerTitle;
  final String officialBannerSubtitle;

  // Drawer
  final String drawerHeaderTitle;
  final String drawerHeaderSubtitle;
  final String drawerFooterText;
  final String drawerLogout;

  // Accessibility Toolbar
  final String a11yToolbarLabel;
  final String a11yDecreaseFont;
  final String a11yDefaultFont;
  final String a11yIncreaseFont;
  final String a11yHighContrast;

  // Document Card / Page Feedback
  final String documentDownload;
  final String feedbackQuestion;
  final String feedbackThanks;
  final String feedbackYes;
  final String feedbackNo;

  /// Tooltip of the app bar back button.
  final String backTooltip;

  /// Label preceding the national ID in the drawer user card.
  final String drawerNationalId;

  static const MeayarLocalizations arabic = MeayarLocalizations(
    locale: Locale('ar'),
    tableEmptyMessage: 'لا توجد بيانات متاحة',
    paginationPrevious: 'السابق',
    paginationNext: 'التالي',
    dialogConfirm: 'تأكيد',
    dialogCancel: 'إلغاء',
    selectPlaceholder: 'اختر من القائمة...',
    datePickerSelectDateGregorian: 'اختيار التاريخ (ميلادي)',
    datePickerSelectDateHijri: 'اختيار التاريخ (هجري)',
    datePickerPlaceholder: 'اختر التاريخ...',
    fileUploadDropzoneTitle: 'انقر لاختيار ملف من جهازك',
    fileUploadDefaultHint: 'ملفات PDF أو صور JPG/PNG بحد أقصى 10 ميغابايت',
    fileUploadFailed: 'فشل الرفع',
    cardStartService: 'ابدأ الخدمة',
    cardViewDetails: 'تفاصيل الخدمة',
    cookieConsentTitle: 'إشعار الخصوصية وملفات تعريف الارتباط',
    cookieConsentDescription: 'تستخدم بوابة معيار للخدمات الحكومية ملفات تعريف الارتباط الأساسية لضمان أمان الجلسات وتقديم الخدمات الرقمية الموثوقة وفق معايير الخصوصية الوطنية.',
    cookieConsentAccept: 'قبول الكل',
    cookieConsentCustomize: 'تخصيص الإعدادات',
    cookieConsentDecline: 'الضرورية فقط',
    cookieConsentSave: 'حفظ التفضيلات',
    cookieConsentNecessaryTitle: 'ملفات تعريف الارتباط الضرورية',
    cookieConsentAnalyticsTitle: 'ملفات تعريف الارتباط التحليلية والإحصائية',
    cookieConsentPreferencesTitle: 'ملفات تعريف الارتباط لتخصيص تجربة المستخدم',
    officialBannerTitle: 'الجمهورية العربية السورية',
    officialBannerSubtitle: 'بوابة الخدمات الرقمية الموحدة',
    drawerHeaderTitle: 'بوابة الخدمات الحكومية',
    drawerHeaderSubtitle: 'الجمهورية العربية السورية',
    drawerFooterText: 'معيار • الهوية الرقمية السورية',
    drawerLogout: 'تسجيل الخروج',
  );

  static const MeayarLocalizations english = MeayarLocalizations(
    locale: Locale('en'),
    tableEmptyMessage: 'No data available',
    paginationPrevious: 'Previous',
    paginationNext: 'Next',
    dialogConfirm: 'Confirm',
    dialogCancel: 'Cancel',
    selectPlaceholder: 'Select from list...',
    datePickerSelectDateGregorian: 'Select Date (Gregorian)',
    datePickerSelectDateHijri: 'Select Date (Hijri)',
    datePickerPlaceholder: 'Select date...',
    previousMonthTooltip: 'Previous Month',
    nextMonthTooltip: 'Next Month',
    fileUploadDropzoneTitle: 'Click to select a file from your device',
    fileUploadDefaultHint: 'PDF or JPG/PNG files up to 10 MB',
    fileUploadFailed: 'Upload failed',
    cardStartService: 'Start Service',
    cardViewDetails: 'Service Details',
    cookieConsentTitle: 'Privacy & Cookies Notice',
    cookieConsentDescription: 'Meayar Government Services portal uses essential cookies to ensure session security and deliver trusted digital services in accordance with national privacy standards.',
    cookieConsentAccept: 'Accept All',
    cookieConsentCustomize: 'Customize Settings',
    cookieConsentDecline: 'Essential Only',
    cookieConsentSave: 'Save Preferences',
    cookieConsentNecessaryTitle: 'Strictly Necessary Cookies',
    cookieConsentAnalyticsTitle: 'Analytics & Performance Cookies',
    cookieConsentPreferencesTitle: 'Personalization & Experience Cookies',
    officialBannerTitle: 'Syrian Arab Republic',
    officialBannerSubtitle: 'Unified Digital Services Portal',
    drawerHeaderTitle: 'Government Services Portal',
    drawerHeaderSubtitle: 'Syrian Arab Republic',
    drawerFooterText: 'Meayar • Syrian Digital Identity',
    drawerLogout: 'Log out',
    a11yToolbarLabel: 'Accessibility:',
    a11yDecreaseFont: 'Decrease font size',
    a11yDefaultFont: 'Default font size',
    a11yIncreaseFont: 'Increase font size',
    a11yHighContrast: 'High contrast',
    documentDownload: 'Download',
    feedbackQuestion: 'Was this page helpful?',
    feedbackThanks: 'Thank you for helping us improve our services!',
    feedbackYes: 'Yes 👍',
    feedbackNo: 'No',
    backTooltip: 'Back',
    drawerNationalId: 'National ID',
  );

  /// Returns a copy with the given strings replaced, e.g. in a custom delegate.
  MeayarLocalizations copyWith({
    Locale? locale,
    String? tableEmptyMessage,
    String? paginationPrevious,
    String? paginationNext,
    String? dialogConfirm,
    String? dialogCancel,
    String? selectPlaceholder,
    String? datePickerSelectDateGregorian,
    String? datePickerSelectDateHijri,
    String? datePickerPlaceholder,
    String? previousMonthTooltip,
    String? nextMonthTooltip,
    String? fileUploadDropzoneTitle,
    String? fileUploadDefaultHint,
    String? fileUploadFailed,
    String? cardStartService,
    String? cardViewDetails,
    String? cookieConsentTitle,
    String? cookieConsentDescription,
    String? cookieConsentAccept,
    String? cookieConsentCustomize,
    String? cookieConsentDecline,
    String? cookieConsentSave,
    String? cookieConsentNecessaryTitle,
    String? cookieConsentAnalyticsTitle,
    String? cookieConsentPreferencesTitle,
    String? officialBannerTitle,
    String? officialBannerSubtitle,
    String? drawerHeaderTitle,
    String? drawerHeaderSubtitle,
    String? drawerFooterText,
    String? drawerLogout,
    String? a11yToolbarLabel,
    String? a11yDecreaseFont,
    String? a11yDefaultFont,
    String? a11yIncreaseFont,
    String? a11yHighContrast,
    String? documentDownload,
    String? feedbackQuestion,
    String? feedbackThanks,
    String? feedbackYes,
    String? feedbackNo,
    String? backTooltip,
    String? drawerNationalId,
  }) {
    return MeayarLocalizations(
      locale: locale ?? this.locale,
      tableEmptyMessage: tableEmptyMessage ?? this.tableEmptyMessage,
      paginationPrevious: paginationPrevious ?? this.paginationPrevious,
      paginationNext: paginationNext ?? this.paginationNext,
      dialogConfirm: dialogConfirm ?? this.dialogConfirm,
      dialogCancel: dialogCancel ?? this.dialogCancel,
      selectPlaceholder: selectPlaceholder ?? this.selectPlaceholder,
      datePickerSelectDateGregorian: datePickerSelectDateGregorian ?? this.datePickerSelectDateGregorian,
      datePickerSelectDateHijri: datePickerSelectDateHijri ?? this.datePickerSelectDateHijri,
      datePickerPlaceholder: datePickerPlaceholder ?? this.datePickerPlaceholder,
      previousMonthTooltip: previousMonthTooltip ?? this.previousMonthTooltip,
      nextMonthTooltip: nextMonthTooltip ?? this.nextMonthTooltip,
      fileUploadDropzoneTitle: fileUploadDropzoneTitle ?? this.fileUploadDropzoneTitle,
      fileUploadDefaultHint: fileUploadDefaultHint ?? this.fileUploadDefaultHint,
      fileUploadFailed: fileUploadFailed ?? this.fileUploadFailed,
      cardStartService: cardStartService ?? this.cardStartService,
      cardViewDetails: cardViewDetails ?? this.cardViewDetails,
      cookieConsentTitle: cookieConsentTitle ?? this.cookieConsentTitle,
      cookieConsentDescription: cookieConsentDescription ?? this.cookieConsentDescription,
      cookieConsentAccept: cookieConsentAccept ?? this.cookieConsentAccept,
      cookieConsentCustomize: cookieConsentCustomize ?? this.cookieConsentCustomize,
      cookieConsentDecline: cookieConsentDecline ?? this.cookieConsentDecline,
      cookieConsentSave: cookieConsentSave ?? this.cookieConsentSave,
      cookieConsentNecessaryTitle: cookieConsentNecessaryTitle ?? this.cookieConsentNecessaryTitle,
      cookieConsentAnalyticsTitle: cookieConsentAnalyticsTitle ?? this.cookieConsentAnalyticsTitle,
      cookieConsentPreferencesTitle: cookieConsentPreferencesTitle ?? this.cookieConsentPreferencesTitle,
      officialBannerTitle: officialBannerTitle ?? this.officialBannerTitle,
      officialBannerSubtitle: officialBannerSubtitle ?? this.officialBannerSubtitle,
      drawerHeaderTitle: drawerHeaderTitle ?? this.drawerHeaderTitle,
      drawerHeaderSubtitle: drawerHeaderSubtitle ?? this.drawerHeaderSubtitle,
      drawerFooterText: drawerFooterText ?? this.drawerFooterText,
      drawerLogout: drawerLogout ?? this.drawerLogout,
      a11yToolbarLabel: a11yToolbarLabel ?? this.a11yToolbarLabel,
      a11yDecreaseFont: a11yDecreaseFont ?? this.a11yDecreaseFont,
      a11yDefaultFont: a11yDefaultFont ?? this.a11yDefaultFont,
      a11yIncreaseFont: a11yIncreaseFont ?? this.a11yIncreaseFont,
      a11yHighContrast: a11yHighContrast ?? this.a11yHighContrast,
      documentDownload: documentDownload ?? this.documentDownload,
      feedbackQuestion: feedbackQuestion ?? this.feedbackQuestion,
      feedbackThanks: feedbackThanks ?? this.feedbackThanks,
      feedbackYes: feedbackYes ?? this.feedbackYes,
      feedbackNo: feedbackNo ?? this.feedbackNo,
      backTooltip: backTooltip ?? this.backTooltip,
      drawerNationalId: drawerNationalId ?? this.drawerNationalId,
    );
  }

  static const LocalizationsDelegate<MeayarLocalizations> delegate = _MeayarLocalizationsDelegate();

  /// Resolves the current localizations from [BuildContext].
  /// If not provided via [Localizations.of], automatically resolves
  /// based on ambient [Locale] (English if en, Arabic otherwise).
  static MeayarLocalizations of(BuildContext context) {
    final localized = Localizations.of<MeayarLocalizations>(context, MeayarLocalizations);
    if (localized != null) return localized;

    final ambientLocale = Localizations.maybeLocaleOf(context) ??
        View.maybeOf(context)?.platformDispatcher.locale ??
        WidgetsBinding.instance.platformDispatcher.locale;

    if (ambientLocale.languageCode == 'en') {
      return english;
    }
    return arabic;
  }
}

class _MeayarLocalizationsDelegate extends LocalizationsDelegate<MeayarLocalizations> {
  const _MeayarLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => true;

  @override
  Future<MeayarLocalizations> load(Locale locale) {
    if (locale.languageCode == 'en') {
      return SynchronousFuture<MeayarLocalizations>(MeayarLocalizations.english);
    }
    return SynchronousFuture<MeayarLocalizations>(MeayarLocalizations.arabic);
  }

  @override
  bool shouldReload(_MeayarLocalizationsDelegate old) => false;
}
