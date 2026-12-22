import 'package:material_ui/material_ui.dart';
import 'package:meayar_flutter/meayar.dart';
import '../tr.dart';
import '../high_contrast.dart';

/// Interactive Component Catalog for MEAYAR Flutter Design System.
/// Complete implementation of all 36 Syrian visual identity components.
class CatalogScreen extends StatefulWidget {
  const CatalogScreen({super.key, this.onOpenDrawer});

  final VoidCallback? onOpenDrawer;

  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  // State for interactive demos
  String _inputDefault = '';
  String _inputPhone = '0933123456';
  String _inputTextarea = '';
  DateTime? _selectedDateMillis;
  DateTime? _selectedHijriDateMillis;
  String _inputError = 'wrong-input';
  int _tabIndexLine = 0;
  int _tabIndexPill = 1;

  // Button Loading & Group State
  bool _buttonLoading = false;
  int _selectedButtonGroupIndex = 0;

  // Cookie Consent State
  bool _showCookieConsentDemo = true;

  // Controls State
  bool _checkboxState1 = true;
  bool _checkboxState2 = false;
  int _selectedRadio = 0;
  bool _switchState1 = true;
  Set<String> _contactChannels = {'sms'};
  String _idType = 'national';
  String _language = 'ar';

  // Select Dropdown State
  static const _governorates = [
    ('دمشق', 'Damascus'),
    ('ريف دمشق', 'Rif Dimashq'),
    ('حلب', 'Aleppo'),
    ('حمص', 'Homs'),
    ('حماة', 'Hama'),
    ('اللاذقية', 'Latakia'),
    ('طرطوس', 'Tartus'),
  ];
  (String, String)? _selectedGovernorate = _governorates.first;

  // OTP State
  String _otpCode = '4821';

  // Rating & Slider State
  int _userRating = 4;
  double _sliderValue = 0.7;

  // Stepper & Pagination State
  int _currentStepperIndex = 1;
  int _currentPageNumber = 2;

  // Progress State
  final double _progressVal = 0.65;

  // File Upload State
  List<({String id, String ar, String en, String size, double progress})>
  _uploadedFiles = [
    (
      id: '1',
      ar: 'البطاقة_الشخصية_الوجه_الأول.pdf',
      en: 'ID_card_first_side.pdf',
      size: '2.4 MB',
      progress: 1.0,
    ),
    (
      id: '2',
      ar: 'سند_إقامة_معتمد.jpg',
      en: 'certified_residence_permit.jpg',
      size: '1.1 MB',
      progress: 0.65,
    ),
  ];

  // Calendar State
  DateTime _calSelectedDate = DateTime(2026, 11, 15);
  int _selectedCalendarTypeIndex = 0;

  // Accessibility Toolbar State

  // Drawer Selected Item State
  String _selectedDrawerItem = 'services';

  @override
  Widget build(BuildContext context) {
    final meayar = context.meayar;
    final colors = meayar.colors;
    final typography = meayar.typography;

    final drawerNavItems = [
      MeayarDrawerItemData(
        id: 'home',
        title: context.tr('الرئيسية', 'Home'),
        icon: MeayarIcons.home,
        isSelected: _selectedDrawerItem == 'home',
      ),
      MeayarDrawerItemData(
        id: 'services',
        title: context.tr('دليل المعاملات', 'Services directory'),
        icon: MeayarIcons.document,
        badge: context.tr('12 خدمة', '12 services'),
        isSelected: _selectedDrawerItem == 'services',
      ),
      MeayarDrawerItemData(
        id: 'calendar',
        title: context.tr('مواعيدي', 'My appointments'),
        icon: MeayarIcons.calendar,
        badge: context.tr('موعد جديد', 'New appointment'),
        isSelected: _selectedDrawerItem == 'calendar',
      ),
      MeayarDrawerItemData(
        id: 'settings',
        title: context.tr('إعدادات الحساب', 'Account settings'),
        icon: MeayarIcons.user,
        isSelected: _selectedDrawerItem == 'settings',
      ),
    ];

    return ListView(
      padding: const EdgeInsets.fromLTRB(16.0, 16.0, 16.0, 96.0),
      children: [
        // Title
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.tr(
                'معرض مكوّنات معيار الشامل',
                'MEAYAR Component Catalog',
              ),
              style: typography.headingMd.copyWith(color: colors.textPrimary),
            ),
            const SizedBox(height: 4.0),
            Text(
              context.tr(
                'المكتبة الكاملة لجميع مكوّنات الهوية الرقمية السورية (MEAYAR Flutter) مع التوافق التام للغة العربية والوضع الداكن.',
                'The complete library of Syrian digital identity components (MEAYAR Flutter), with full Arabic and dark mode support.',
              ),
              style: typography.textSm.copyWith(color: colors.textSecondary),
            ),
          ],
        ),
        const SizedBox(height: 24.0),

        // 0. Official Headers & App Bars
        MeayarCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.tr(
                  'الترويسات والأشرطة العُلوية الرسمية (Official Headers & App Bars)',
                  'Official Headers & App Bars',
                ),
                style: typography.heading2xs.copyWith(
                  color: colors.textPrimary,
                ),
              ),
              const SizedBox(height: 16.0),
              Text(
                context.tr(
                  'الشريط الحكومي الموحد (Official Banner):',
                  'Official government banner:',
                ),
                style: typography.textSmMedium.copyWith(
                  color: colors.textSecondary,
                ),
              ),
              const SizedBox(height: 8.0),
              Container(
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8.0),
                ),
                foregroundDecoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8.0),
                  border: Border.all(color: colors.borderSubtle, width: 1.0),
                ),
                child: const MeayarOfficialBanner(),
              ),
              const SizedBox(height: 16.0),
              Text(
                context.tr(
                  'شريط التطبيق العُلوي (Top App Bar):',
                  'Top app bar:',
                ),
                style: typography.textSmMedium.copyWith(
                  color: colors.textSecondary,
                ),
              ),
              const SizedBox(height: 8.0),
              Container(
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8.0),
                ),
                foregroundDecoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8.0),
                  border: Border.all(color: colors.borderSubtle, width: 1.0),
                ),
                child: MeayarTopAppBar(
                  useSafeArea: false,
                  showBottomBorder: false,
                  title: context.tr(
                    'بوابة المعاملات الحكومية',
                    'Government Services Portal',
                  ),
                  onNavigationPressed: widget.onOpenDrawer,
                  leading: IconButton(
                    icon: const Icon(MeayarIcons.menu),
                    onPressed: widget.onOpenDrawer,
                    tooltip: context.tr('القائمة الجانبية', 'Side menu'),
                    color: colors.iconPrimary,
                  ),
                  actions: [
                    MeayarIconButton(
                      onPressed: () {},
                      icon: const Icon(MeayarIcons.search, size: 20.0),
                    ),
                    MeayarIconButton(
                      onPressed: () {},
                      icon: const Icon(MeayarIcons.helpOutline, size: 20.0),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24.0),

        // 1. Breadcrumbs
        MeayarCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.tr('مسار التصفح (Breadcrumbs):', 'Breadcrumbs:'),
                style: typography.textSmMedium.copyWith(
                  color: colors.textSecondary,
                ),
              ),
              const SizedBox(height: 8.0),
              MeayarBreadcrumbs(
                items: [
                  context.tr('الرئيسية', 'Home'),
                  context.tr('الخدمات الإلكترونية', 'E-services'),
                  context.tr('وزارة الصحة', 'Ministry of Health'),
                  context.tr('حجز موعد', 'Book appointment'),
                ],
                onItemClick: (_) {},
              ),
            ],
          ),
        ),
        const SizedBox(height: 24.0),

        // 2. Tabs Section (Line & Pill)
        MeayarCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.tr('التبويبات (Tabs)', 'Tabs'),
                style: typography.heading2xs.copyWith(
                  color: colors.textPrimary,
                ),
              ),
              const SizedBox(height: 16.0),
              Text(
                context.tr('نمط الخط (Line):', 'Line style:'),
                style: typography.textSmMedium.copyWith(
                  color: colors.textSecondary,
                ),
              ),
              const SizedBox(height: 8.0),
              MeayarTabs(
                tabs: [
                  context.tr('نظرة عامة', 'Overview'),
                  context.tr('الطلبات الحالية', 'Current requests'),
                  context.tr('الأرشيف', 'Archive'),
                ],
                selectedIndex: _tabIndexLine,
                onTabSelected: (idx) => setState(() => _tabIndexLine = idx),
                variant: MeayarTabStyle.line,
              ),
              const SizedBox(height: 16.0),
              Text(
                context.tr('نمط الكبسولة (Pill):', 'Pill style:'),
                style: typography.textSmMedium.copyWith(
                  color: colors.textSecondary,
                ),
              ),
              const SizedBox(height: 8.0),
              MeayarTabs(
                tabs: [
                  context.tr('يومي', 'Daily'),
                  context.tr('أسبوعي', 'Weekly'),
                  context.tr('شهري', 'Monthly'),
                  context.tr('سنوي', 'Yearly'),
                ],
                selectedIndex: _tabIndexPill,
                onTabSelected: (idx) => setState(() => _tabIndexPill = idx),
                variant: MeayarTabStyle.pill,
              ),
            ],
          ),
        ),
        const SizedBox(height: 24.0),

        // 3. Tags & Badges Section (All 7 colors and 3 hierarchies)
        MeayarCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.tr(
                  'الشارات والتصنيفات (Tags & Badges)',
                  'Tags & Badges',
                ),
                style: typography.heading2xs.copyWith(
                  color: colors.textPrimary,
                ),
              ),
              const SizedBox(height: 16.0),
              Text(
                context.tr(
                  'الألوان الرسمية السبعة (Secondary):',
                  'The seven official colors (Secondary):',
                ),
                style: typography.textSmMedium.copyWith(
                  color: colors.textSecondary,
                ),
              ),
              const SizedBox(height: 8.0),
              Wrap(
                spacing: 8.0,
                runSpacing: 8.0,
                children: [
                  MeayarTag(
                    text: context.tr(
                      'أخضر سوري (Primary)',
                      'Syrian green (Primary)',
                    ),
                    color: MeayarTagColor.primary,
                  ),
                  MeayarTag(
                    text: context.tr('مكتمل (Green)', 'Completed (Green)'),
                    color: MeayarTagColor.green,
                  ),
                  MeayarTag(
                    text: context.tr('عاجل (Red)', 'Urgent (Red)'),
                    color: MeayarTagColor.red,
                  ),
                  MeayarTag(
                    text: context.tr(
                      'قيد المعالجة (Yellow)',
                      'In progress (Yellow)',
                    ),
                    color: MeayarTagColor.yellow,
                  ),
                  MeayarTag(
                    text: context.tr('مميّز (Gold)', 'Featured (Gold)'),
                    color: MeayarTagColor.gold,
                  ),
                  MeayarTag(
                    text: context.tr('معلومات (Blue)', 'Information (Blue)'),
                    color: MeayarTagColor.blue,
                  ),
                  MeayarTag(
                    text: context.tr('مسودة (Gray)', 'Draft (Gray)'),
                    color: MeayarTagColor.gray,
                  ),
                ],
              ),
              const SizedBox(height: 16.0),
              Text(
                context.tr(
                  'مستويات الظهور (Filled, Secondary, Outlined):',
                  'Hierarchy levels (Filled, Secondary, Outlined):',
                ),
                style: typography.textSmMedium.copyWith(
                  color: colors.textSecondary,
                ),
              ),
              const SizedBox(height: 8.0),
              Wrap(
                spacing: 8.0,
                runSpacing: 8.0,
                children: [
                  MeayarTag(
                    text: context.tr('ممتلئ Filled', 'Filled'),
                    color: MeayarTagColor.primary,
                    hierarchy: MeayarTagHierarchy.filled,
                  ),
                  MeayarTag(
                    text: context.tr('ثانوي Secondary', 'Secondary'),
                    color: MeayarTagColor.primary,
                    hierarchy: MeayarTagHierarchy.secondary,
                  ),
                  MeayarTag(
                    text: context.tr('محدد Outlined', 'Outlined'),
                    color: MeayarTagColor.primary,
                    hierarchy: MeayarTagHierarchy.outlined,
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 24.0),

        // 4. Buttons & Icon-Only Buttons
        MeayarCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.tr(
                  'الأزرار وأزرار الأيقونات (Buttons & Icon Buttons)',
                  'Buttons & Icon Buttons',
                ),
                style: typography.heading2xs.copyWith(
                  color: colors.textPrimary,
                ),
              ),
              const SizedBox(height: 16.0),
              Text(
                context.tr('الأنماط (Hierarchy):', 'Hierarchy:'),
                style: typography.textSmMedium.copyWith(
                  color: colors.textSecondary,
                ),
              ),
              const SizedBox(height: 8.0),
              Wrap(
                spacing: 8.0,
                runSpacing: 8.0,
                children: [
                  MeayarButton(
                    text: context.tr('رئيسي Primary', 'Primary'),
                    onPressed: () {},
                    variant: MeayarButtonVariant.primary,
                  ),
                  MeayarButton(
                    text: context.tr('ثانوي Secondary', 'Secondary'),
                    onPressed: () {},
                    variant: MeayarButtonVariant.secondary,
                  ),
                  MeayarButton(
                    text: context.tr('محدد Outlined', 'Outlined'),
                    onPressed: () {},
                    variant: MeayarButtonVariant.outlined,
                  ),
                  MeayarButton(
                    text: context.tr('شفاف Ghost', 'Ghost'),
                    onPressed: () {},
                    variant: MeayarButtonVariant.ghost,
                  ),
                  MeayarButton(
                    text: context.tr('تحذيري Destructive', 'Destructive'),
                    onPressed: () {},
                    variant: MeayarButtonVariant.destructive,
                  ),
                ],
              ),
              const SizedBox(height: 16.0),
              Text(
                context.tr('الأحجام (XL..XS):', 'Sizes (XL..XS):'),
                style: typography.textSmMedium.copyWith(
                  color: colors.textSecondary,
                ),
              ),
              const SizedBox(height: 8.0),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    MeayarButton(
                      text: 'XL 60',
                      size: MeayarButtonSize.xl,
                      onPressed: () {},
                    ),
                    const SizedBox(width: 8.0),
                    MeayarButton(
                      text: 'LG 48',
                      size: MeayarButtonSize.lg,
                      onPressed: () {},
                    ),
                    const SizedBox(width: 8.0),
                    MeayarButton(
                      text: 'MD 44',
                      size: MeayarButtonSize.md,
                      onPressed: () {},
                    ),
                    const SizedBox(width: 8.0),
                    MeayarButton(
                      text: 'SM 32',
                      size: MeayarButtonSize.sm,
                      onPressed: () {},
                    ),
                    const SizedBox(width: 8.0),
                    MeayarButton(
                      text: 'XS',
                      size: MeayarButtonSize.xs,
                      onPressed: () {},
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16.0),
              Text(
                context.tr(
                  'أزرار الأيقونات فقط (Icon Only):',
                  'Icon-only buttons:',
                ),
                style: typography.textSmMedium.copyWith(
                  color: colors.textSecondary,
                ),
              ),
              const SizedBox(height: 8.0),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    MeayarIconButton(
                      onPressed: () {},
                      size: MeayarButtonSize.xl,
                      variant: MeayarButtonVariant.primary,
                      icon: const Icon(MeayarIcons.search),
                    ),
                    const SizedBox(width: 8.0),
                    MeayarIconButton(
                      onPressed: () {},
                      size: MeayarButtonSize.lg,
                      variant: MeayarButtonVariant.secondary,
                      icon: const Icon(MeayarIcons.add),
                    ),
                    const SizedBox(width: 8.0),
                    MeayarIconButton(
                      onPressed: () {},
                      size: MeayarButtonSize.md,
                      variant: MeayarButtonVariant.outlined,
                      icon: const Icon(MeayarIcons.check),
                    ),
                    const SizedBox(width: 8.0),
                    MeayarIconButton(
                      onPressed: () {},
                      size: MeayarButtonSize.sm,
                      variant: MeayarButtonVariant.ghost,
                      icon: const Icon(MeayarIcons.close),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16.0),
              Wrap(
                spacing: 8.0,
                runSpacing: 8.0,
                children: [
                  MeayarButton(
                    text: context.tr(
                      'انقر لتفعيل التحميل',
                      'Tap to start loading',
                    ),
                    loading: _buttonLoading,
                    onPressed: () {
                      setState(() => _buttonLoading = true);
                      Future.delayed(const Duration(seconds: 2), () {
                        if (mounted) setState(() => _buttonLoading = false);
                      });
                    },
                    variant: MeayarButtonVariant.primary,
                    leading: const Icon(MeayarIcons.add),
                  ),
                  MeayarButton(
                    text: context.tr('معطل (Disabled)', 'Disabled'),
                    enabled: false,
                    onPressed: null,
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 24.0),

        // 4b. Button Groups
        MeayarCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.tr(
                  'مجموعات الأزرار المتصلة (Button Groups)',
                  'Button Groups',
                ),
                style: typography.heading2xs.copyWith(
                  color: colors.textPrimary,
                ),
              ),
              const SizedBox(height: 4.0),
              Text(
                context.tr(
                  'أزرار مجمعة متصلة للحالات المتعددة والتنقل السريع مع حواف خارجية منحنية تلقائياً حسب اتجاه النص العربي/الإنجليزي:',
                  'Connected buttons for multiple states and quick navigation, with outer corners rounded to match Arabic or English text direction:',
                ),
                style: typography.textSm.copyWith(color: colors.textSecondary),
              ),
              const SizedBox(height: 16.0),
              Text(
                context.tr(
                  'مجموعة خيارات أحادية (Single Selection - SegmentedButton):',
                  'Single selection (SegmentedButton):',
                ),
                style: typography.textSmMedium.copyWith(
                  color: colors.textSecondary,
                ),
              ),
              const SizedBox(height: 8.0),
              MeayarSegmentedButton(
                items: [
                  MeayarButtonGroupItem(
                    title: context.tr('يومي', 'Daily'),
                    leading: const Icon(MeayarIcons.calendar, size: 16.0),
                  ),
                  MeayarButtonGroupItem(
                    title: context.tr('أسبوعي', 'Weekly'),
                    leading: const Icon(MeayarIcons.clock, size: 16.0),
                  ),
                  MeayarButtonGroupItem(
                    title: context.tr('شهري', 'Monthly'),
                    leading: const Icon(MeayarIcons.document, size: 16.0),
                  ),
                ],
                selectedIndex: _selectedButtonGroupIndex,
                onItemSelected: (idx) =>
                    setState(() => _selectedButtonGroupIndex = idx),
                size: MeayarButtonSize.md,
              ),
              const SizedBox(height: 16.0),
              Text(
                context.tr(
                  'مجموعة إجراءات مستقلة (Actions):',
                  'Independent actions:',
                ),
                style: typography.textSmMedium.copyWith(
                  color: colors.textSecondary,
                ),
              ),
              const SizedBox(height: 8.0),
              MeayarButtonGroup(
                items: [
                  MeayarButtonGroupItem(
                    title: context.tr('معاينة', 'Preview'),
                    leading: const Icon(MeayarIcons.search, size: 16.0),
                  ),
                  MeayarButtonGroupItem(
                    title: context.tr('تحميل', 'Download'),
                    leading: const Icon(MeayarIcons.upload, size: 16.0),
                  ),
                  MeayarButtonGroupItem(
                    title: context.tr('مشاركة', 'Share'),
                    leading: const Icon(MeayarIcons.arrowForward, size: 16.0),
                  ),
                ],
                onItemSelected: (_) {},
                size: MeayarButtonSize.sm,
                variant: MeayarButtonVariant.secondary,
              ),
            ],
          ),
        ),
        const SizedBox(height: 24.0),

        // 5. Inputs & Textarea Section
        MeayarCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.tr(
                  'حقول الإدخال ومربعات النصوص (Inputs & Textarea)',
                  'Inputs & Textarea',
                ),
                style: typography.heading2xs.copyWith(
                  color: colors.textPrimary,
                ),
              ),
              const SizedBox(height: 16.0),
              MeayarTextField(
                label: context.tr('الاسم الكامل', 'Full name'),
                isMandatory: true,
                placeholder: context.tr(
                  'أدخل اسمك الثلاثي كما في الهوية...',
                  'Enter your full name as on your ID...',
                ),
                helperText: context.tr(
                  'يجب أن يتطابق الاسم مع قيود السجل المدني',
                  'The name must match the civil registry records',
                ),
                leading: const Icon(MeayarIcons.user),
                initialValue: _inputDefault,
                onChanged: (v) => _inputDefault = v,
              ),
              const SizedBox(height: 16.0),
              MeayarTextField(
                label: context.tr(
                  'رقم الهاتف المحمول (LTR في نموذج RTL)',
                  'Mobile number (LTR in an RTL form)',
                ),
                isMandatory: true,
                forceLtrContent: true,
                placeholder: '+963 9xxxxxxxx',
                helperText: context.tr(
                  'يتم الحفاظ على اتجاه الأرقام من اليسار لليمين',
                  'Digits stay left-to-right',
                ),
                leading: const Icon(MeayarIcons.phone),
                initialValue: _inputPhone,
                onChanged: (v) => _inputPhone = v,
              ),
              const SizedBox(height: 16.0),
              MeayarTextField(
                label: context.tr(
                  'الملاحظات الإضافية (Textarea / Multiline)',
                  'Additional notes (Multiline)',
                ),
                placeholder: context.tr(
                  'اكتب تفاصيل المعاملة هنا...',
                  'Write the request details here...',
                ),
                minLines: 3,
                maxLines: null,
                initialValue: _inputTextarea,
                onChanged: (v) => _inputTextarea = v,
              ),
              const SizedBox(height: 16.0),
              MeayarDatePicker(
                selectedDate: _selectedDateMillis,
                onDateSelected: (d) => setState(() => _selectedDateMillis = d),
                label: context.tr(
                  'تاريخ المعاملة (ميلادي - Gregorian Date Picker)',
                  'Request date (Gregorian date picker)',
                ),
                isMandatory: true,
              ),
              const SizedBox(height: 16.0),
              MeayarDatePicker(
                selectedDate: _selectedHijriDateMillis,
                onDateSelected: (d) =>
                    setState(() => _selectedHijriDateMillis = d),
                label: context.tr(
                  'تاريخ المعاملة (هجري - Hijri Date Picker)',
                  'Request date (Hijri date picker)',
                ),
                calendarType: MeayarCalendarType.hijri,
                placeholder: context.tr(
                  'اختر التاريخ الهجري...',
                  'Select the Hijri date...',
                ),
              ),
              const SizedBox(height: 16.0),
              MeayarTextField(
                label: context.tr('البريد الإلكتروني', 'Email'),
                keyboardType: TextInputType.emailAddress,
                isError: true,
                errorMessage: context.tr(
                  'صيغة البريد الإلكتروني غير صالحة',
                  'Invalid email format',
                ),
                leading: const Icon(MeayarIcons.warning),
                initialValue: _inputError,
                onChanged: (v) => _inputError = v,
              ),
            ],
          ),
        ),
        const SizedBox(height: 24.0),

        // 6. OTP Input Section
        MeayarCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.tr(
                  'رمز التحقق (OTP Input)',
                  'Verification code (OTP Input)',
                ),
                style: typography.heading2xs.copyWith(
                  color: colors.textPrimary,
                ),
              ),
              const SizedBox(height: 4.0),
              Text(
                context.tr(
                  'حقل إدخال رمز التحقق الرقمي مع محاذاة LTR واستجابة فورية للوحة المفاتيح:',
                  'Numeric verification code field with LTR alignment and instant keyboard response:',
                ),
                style: typography.textSm.copyWith(color: colors.textSecondary),
              ),
              const SizedBox(height: 16.0),
              Center(
                child: MeayarOtpInput(
                  length: 4,
                  value: _otpCode,
                  onChanged: (v) => setState(() => _otpCode = v),
                ),
              ),
              const SizedBox(height: 12.0),
              Text(
                context.tr(
                  'الرمز المدخل حالياً: $_otpCode',
                  'Current code: $_otpCode',
                ),
                style: typography.textXsMedium.copyWith(
                  color: colors.textBrand,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24.0),

        // 7. Stepper Section
        MeayarCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.tr('مؤشر الخطوات (Stepper)', 'Stepper'),
                style: typography.heading2xs.copyWith(
                  color: colors.textPrimary,
                ),
              ),
              const SizedBox(height: 16.0),
              MeayarStepper(
                steps: [
                  MeayarStep(
                    title: context.tr('بيانات المتقدم', 'Applicant details'),
                  ),
                  MeayarStep(title: context.tr('حجز الموعد', 'Appointment')),
                  MeayarStep(title: context.tr('دفع الرسوم', 'Payment')),
                  MeayarStep(title: context.tr('تأكيد الطلب', 'Confirmation')),
                ],
                currentStepIndex: _currentStepperIndex,
              ),
              const SizedBox(height: 16.0),
              Row(
                children: [
                  MeayarButton(
                    text: context.tr('الخطوة السابقة', 'Previous step'),
                    size: MeayarButtonSize.sm,
                    variant: MeayarButtonVariant.outlined,
                    onPressed: () {
                      setState(() {
                        _currentStepperIndex = (_currentStepperIndex - 1).clamp(
                          0,
                          3,
                        );
                      });
                    },
                  ),
                  const SizedBox(width: 8.0),
                  MeayarButton(
                    text: context.tr('الخطوة التالية', 'Next step'),
                    size: MeayarButtonSize.sm,
                    variant: MeayarButtonVariant.primary,
                    onPressed: () {
                      setState(() {
                        _currentStepperIndex = (_currentStepperIndex + 1).clamp(
                          0,
                          3,
                        );
                      });
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 24.0),

        // 8. Service Card Demonstration
        MeayarCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.tr(
                  'بطاقة الخدمة الحكومية (Service Card)',
                  'Government Service Card',
                ),
                style: typography.heading2xs.copyWith(
                  color: colors.textPrimary,
                ),
              ),
              const SizedBox(height: 16.0),
              MeayarServiceCard(
                title: context.tr(
                  'تجديد البطاقة الشخصية إلكترونياً',
                  'Renew your ID card online',
                ),
                description: context.tr(
                  'خدمة للمواطنين داخل القطر لتجديد الهوية المدنية مع التوصيل إلى العنوان المعتمد.',
                  'For citizens inside the country to renew their civil ID, delivered to the registered address.',
                ),
                tagText: context.tr('خدمة شائعة', 'Popular'),
                tagColor: MeayarTagColor.primary,
                icon: MeayarIcons.user,
                metaList: [
                  MeayarServiceMeta(
                    icon: MeayarIcons.clock,
                    label: context.tr('المدة', 'Duration'),
                    value: context.tr('5 أيام', '5 days'),
                  ),
                  MeayarServiceMeta(
                    icon: MeayarIcons.document,
                    label: context.tr('الرسوم', 'Fees'),
                    value: context.tr('10,000 ل.س', 'SYP 10,000'),
                  ),
                  MeayarServiceMeta(
                    icon: MeayarIcons.building,
                    label: context.tr('القناة', 'Channel'),
                    value: context.tr('إلكتروني', 'Online'),
                  ),
                ],
                onStartService: () {
                  showDialog<void>(
                    context: context,
                    builder: (dialogCtx) => MeayarDialog(
                      title: context.tr(
                        'تجديد البطاقة الشخصية إلكترونياً',
                        'Renew your ID card online',
                      ),
                      description: context.tr(
                        'يرجى تأكيد الرغبة في بدء معاملة تجديد البطاقة الشخصية. سيتم توجيهك لاستكمال المتطلبات الرسمية.',
                        'Confirm that you want to start the ID card renewal. You will be guided through the official requirements.',
                      ),
                      confirmText: context.tr('متابعة الطلب', 'Continue'),
                      cancelText: context.tr('إلغاء', 'Cancel'),
                      icon: const Icon(MeayarIcons.document, size: 24.0),
                      onConfirm: () => Navigator.of(dialogCtx).pop(),
                      onCancel: () => Navigator.of(dialogCtx).pop(),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
        const SizedBox(height: 24.0),

        // 9. Stat Cards Section
        MeayarCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.tr('بطاقات الإحصائيات (Stat Cards)', 'Stat Cards'),
                style: typography.heading2xs.copyWith(
                  color: colors.textPrimary,
                ),
              ),
              const SizedBox(height: 16.0),
              MeayarStatCard(
                title: context.tr(
                  'إجمالي المعاملات الحكومية المنجزة',
                  'Total government requests completed',
                ),
                value: '142,850',
                description: context.tr(
                  'محدثة حتى اليوم، مقارنة بإحصائيات الشهر الماضي',
                  'Updated today, compared with last month',
                ),
                delta: '+14.8%',
                isPositiveDelta: true,
                icon: MeayarIcons.document,
              ),
              const SizedBox(height: 12.0),
              Row(
                children: [
                  Expanded(
                    child: MeayarStatCard(
                      title: context.tr('المعاملات', 'Requests'),
                      value: '142K',
                      delta: '+14%',
                      isPositiveDelta: true,
                      icon: MeayarIcons.document,
                    ),
                  ),
                  const SizedBox(width: 10.0),
                  Expanded(
                    child: MeayarStatCard(
                      title: context.tr('قيد المعالجة', 'In progress'),
                      value: '1,420',
                      delta: '-3.2%',
                      isPositiveDelta: false,
                      icon: MeayarIcons.clock,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 24.0),

        // 10. Select Dropdown Menu
        MeayarCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.tr(
                  'القوائم المنسدلة (Select / Dropdown)',
                  'Select / Dropdown',
                ),
                style: typography.heading2xs.copyWith(
                  color: colors.textPrimary,
                ),
              ),
              const SizedBox(height: 16.0),
              MeayarSelect<(String, String)>(
                items: _governorates,
                selectedItem: _selectedGovernorate,
                onItemSelected: (v) => setState(() => _selectedGovernorate = v),
                itemLabel: (it) => context.tr(it.$1, it.$2),
                label: context.tr('المحافظة', 'Governorate'),
                isMandatory: true,
                placeholder: context.tr(
                  'اختر المحافظة...',
                  'Select a governorate...',
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24.0),

        // 11. Selection Controls (Checkbox, Radio, Switch)
        MeayarCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.tr(
                  'عناصر الاختيار والتحكم (Form Controls)',
                  'Form Controls',
                ),
                style: typography.heading2xs.copyWith(
                  color: colors.textPrimary,
                ),
              ),
              const SizedBox(height: 16.0),
              MeayarCheckbox(
                value: _checkboxState1,
                onChanged: (v) => setState(() => _checkboxState1 = v),
                label: context.tr(
                  'أوافق على الشروط والأحكام الرسمية',
                  'I accept the official terms and conditions',
                ),
                description: context.tr(
                  'يتطلب تفعيل هذا الخيار موافقة المستخدم على سياسة الخصوصية',
                  'Turning this on requires agreeing to the privacy policy',
                ),
              ),
              const SizedBox(height: 8.0),
              MeayarCheckbox(
                value: _checkboxState2,
                onChanged: (v) => setState(() => _checkboxState2 = v),
                label: context.tr(
                  'استلام الإشعارات عبر الرسائل النصية القصيرة',
                  'Receive notifications by SMS',
                ),
              ),
              const SizedBox(height: 12.0),
              const MeayarDivider(),
              const SizedBox(height: 12.0),
              MeayarRadio<int>(
                value: 0,
                groupValue: _selectedRadio,
                onChanged: (v) => setState(() => _selectedRadio = v),
                label: context.tr(
                  'الدفع الإلكتروني عبر الحساب البنكي الموحد',
                  'Pay online from your unified bank account',
                ),
                description: context.tr(
                  'خصم مباشر من الحساب المصرفي دون رسوم إضافية',
                  'Debited directly from your bank account with no extra fees',
                ),
              ),
              const SizedBox(height: 8.0),
              MeayarRadio<int>(
                value: 1,
                groupValue: _selectedRadio,
                onChanged: (v) => setState(() => _selectedRadio = v),
                label: context.tr(
                  'الدفع نقداً عند استلام المعاملة',
                  'Pay cash on collection',
                ),
                description: context.tr(
                  'يتطلب الحضور إلى مركز الخدمة خلال 3 أيام عمل',
                  'Visit the service center within 3 business days',
                ),
              ),
              const SizedBox(height: 12.0),
              const MeayarDivider(),
              const SizedBox(height: 12.0),
              MeayarSwitch(
                value: _switchState1,
                onChanged: (v) => setState(() => _switchState1 = v),
                label: context.tr(
                  'التحقق بخطوتين (2FA)',
                  'Two-step verification (2FA)',
                ),
                description: context.tr(
                  'طلب رمز OTP إضافي عند تسجيل الدخول',
                  'Ask for an extra OTP code at sign-in',
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24.0),

        // 11b. Groups, Link and Language Switcher
        MeayarCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 16.0,
            children: [
              Text(
                context.tr(
                  'المجموعات والروابط واللغة (Groups, Link, Language)',
                  'Groups, Link & Language',
                ),
                style: typography.heading2xs.copyWith(
                  color: colors.textPrimary,
                ),
              ),
              MeayarCheckboxGroup<String>(
                label: context.tr(
                  'طرق التواصل المفضّلة',
                  'Preferred contact methods',
                ),
                orientation: Axis.horizontal,
                choices: [
                  MeayarChoice(
                    value: 'sms',
                    label: context.tr('رسالة نصية', 'Text message'),
                  ),
                  MeayarChoice(
                    value: 'email',
                    label: context.tr('بريد إلكتروني', 'Email'),
                  ),
                  MeayarChoice(
                    value: 'call',
                    label: context.tr('اتصال', 'Phone call'),
                  ),
                ],
                values: _contactChannels,
                onChanged: (v) => setState(() => _contactChannels = v),
              ),
              MeayarRadioGroup<String>(
                label: context.tr('نوع الهوية', 'ID type'),
                choices: [
                  MeayarChoice(
                    value: 'national',
                    label: context.tr('هوية وطنية', 'National ID'),
                    description: context.tr('للمواطنين.', 'For citizens.'),
                  ),
                  MeayarChoice(
                    value: 'residence',
                    label: context.tr('إقامة', 'Residency permit'),
                    description: context.tr('للمقيمين.', 'For residents.'),
                  ),
                  MeayarChoice(
                    value: 'passport',
                    label: context.tr('جواز سفر', 'Passport'),
                    enabled: false,
                  ),
                ],
                groupValue: _idType,
                onChanged: (v) => setState(() => _idType = v),
              ),
              MeayarLink(
                label: context.tr('سياسة الخصوصية', 'Privacy policy'),
                onPressed: () {},
              ),
              MeayarLink(
                label: context.tr('البوابة الرسمية', 'Official portal'),
                external: true,
                onPressed: () {},
              ),
              MeayarLanguageSwitcher(
                value: _language,
                onChanged: (v) => setState(() => _language = v),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24.0),

        // 12. Rating & Slider Section
        MeayarCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.tr(
                  'التقييم وأشرطة التمرير (Rating & Slider)',
                  'Rating & Slider',
                ),
                style: typography.heading2xs.copyWith(
                  color: colors.textPrimary,
                ),
              ),
              const SizedBox(height: 16.0),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    context.tr('تقييم جودة الخدمة:', 'Rate the service:'),
                    style: typography.textSmMedium.copyWith(
                      color: colors.textSecondary,
                    ),
                  ),
                  MeayarRating(
                    rating: _userRating.toDouble(),
                    onRatingChanged: (r) =>
                        setState(() => _userRating = r.round()),
                  ),
                ],
              ),
              const SizedBox(height: 12.0),
              const MeayarDivider(),
              const SizedBox(height: 12.0),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.tr(
                      'نسبة الإنجاز المطلوبة: ${(_sliderValue * 100).toInt()}%',
                      'Target completion: ${(_sliderValue * 100).toInt()}%',
                    ),
                    style: typography.textSmMedium.copyWith(
                      color: colors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 6.0),
                  MeayarSlider(
                    value: _sliderValue,
                    onChanged: (v) => setState(() => _sliderValue = v),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 24.0),

        // 13. Dividers (Horizontal & Vertical)
        MeayarCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.tr('الفواصل (Dividers)', 'Dividers'),
                style: typography.heading2xs.copyWith(
                  color: colors.textPrimary,
                ),
              ),
              const SizedBox(height: 16.0),
              Text(
                context.tr(
                  'فاصل أفقي (Horizontal Divider):',
                  'Horizontal divider:',
                ),
                style: typography.textSmMedium.copyWith(
                  color: colors.textSecondary,
                ),
              ),
              const SizedBox(height: 8.0),
              const MeayarDivider(),
              const SizedBox(height: 16.0),
              Text(
                context.tr(
                  'فاصل عمودي داخل شريط إجراءات (Vertical Divider):',
                  'Vertical divider in an action bar:',
                ),
                style: typography.textSmMedium.copyWith(
                  color: colors.textSecondary,
                ),
              ),
              const SizedBox(height: 12.0),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  MeayarButton(
                    text: context.tr('تعديل', 'Edit'),
                    size: MeayarButtonSize.sm,
                    variant: MeayarButtonVariant.ghost,
                    onPressed: () {},
                  ),
                  const SizedBox(width: 8.0),
                  const SizedBox(height: 20.0, child: MeayarVerticalDivider()),
                  const SizedBox(width: 8.0),
                  MeayarButton(
                    text: context.tr('مشاركة', 'Share'),
                    size: MeayarButtonSize.sm,
                    variant: MeayarButtonVariant.ghost,
                    onPressed: () {},
                  ),
                  const SizedBox(width: 8.0),
                  const SizedBox(height: 20.0, child: MeayarVerticalDivider()),
                  const SizedBox(width: 8.0),
                  MeayarButton(
                    text: context.tr('طباعة', 'Print'),
                    size: MeayarButtonSize.sm,
                    variant: MeayarButtonVariant.ghost,
                    onPressed: () {},
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 24.0),

        // 14. Pagination Section
        MeayarCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.tr('ترقيم الصفحات (Pagination)', 'Pagination'),
                style: typography.heading2xs.copyWith(
                  color: colors.textPrimary,
                ),
              ),
              const SizedBox(height: 16.0),
              Text(
                context.tr(
                  'النمط الافتراضي مع تسميات التنقل (Default with Labels):',
                  'Default with navigation labels:',
                ),
                style: typography.textSmMedium.copyWith(
                  color: colors.textSecondary,
                ),
              ),
              const SizedBox(height: 8.0),
              MeayarPagination(
                currentPage: _currentPageNumber,
                totalPages: 5,
                onPageChanged: (p) => setState(() => _currentPageNumber = p),
                showLabels: true,
              ),
              const SizedBox(height: 16.0),
              Text(
                context.tr(
                  'النمط المبسط بالأرقام فقط (Minimal Centered):',
                  'Minimal, numbers only:',
                ),
                style: typography.textSmMedium.copyWith(
                  color: colors.textSecondary,
                ),
              ),
              const SizedBox(height: 8.0),
              MeayarPagination(
                currentPage: _currentPageNumber,
                totalPages: 5,
                onPageChanged: (p) => setState(() => _currentPageNumber = p),
                showLabels: false,
              ),
            ],
          ),
        ),
        const SizedBox(height: 24.0),

        // 14b. Document Card & Page Feedback
        MeayarCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.tr(
                  'المستندات الرسمية وتقييم الصفحة (Document & Feedback)',
                  'Documents & Page Feedback',
                ),
                style: typography.heading2xs.copyWith(
                  color: colors.textPrimary,
                ),
              ),
              const SizedBox(height: 16.0),
              MeayarDocumentCard(
                title: context.tr(
                  'المرسوم التشريعي رقم 14 الخاص بالتحول الرقمي',
                  'Legislative Decree No. 14 on Digital Transformation',
                ),
                fileType: 'PDF',
                fileSize: '2.4 MB',
                onDownload: () {},
              ),
              const SizedBox(height: 16.0),
              const MeayarPageFeedback(),
            ],
          ),
        ),
        const SizedBox(height: 24.0),

        // 15. Accordion Section
        MeayarCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.tr('القوائم القابلة للطي (Accordion)', 'Accordion'),
                style: typography.heading2xs.copyWith(
                  color: colors.textPrimary,
                ),
              ),
              const SizedBox(height: 16.0),
              MeayarAccordion(
                title: context.tr(
                  'ما هي الأوراق المطلوبة لتجديد جواز السفر؟',
                  'What documents do I need to renew my passport?',
                ),
                initiallyExpanded: true,
                content: Text(
                  context.tr(
                    'يتطلب تقديم البطاقة الشخصية الأصلية، صورتين شخصيتين ملونتين بخلفية بيضاء، ودفع الرسوم المقررة عبر المنظومة الإلكترونية.',
                    'You need your original ID card, two color photos with a white background, and payment of the fees through the online system.',
                  ),
                  style: typography.textSm.copyWith(
                    color: colors.textSecondary,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24.0),

        // 16. Indicators (Progress, Spinner & Skeleton)
        MeayarCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.tr(
                  'مؤشرات التحميل والتقدم (Progress, Spinner & Skeleton)',
                  'Progress, Spinner & Skeleton',
                ),
                style: typography.heading2xs.copyWith(
                  color: colors.textPrimary,
                ),
              ),
              const SizedBox(height: 16.0),
              Text(
                context.tr(
                  'شريط التقدم الخطي (Progress Bar):',
                  'Linear progress bar:',
                ),
                style: typography.textSmMedium.copyWith(
                  color: colors.textSecondary,
                ),
              ),
              const SizedBox(height: 8.0),
              MeayarProgressBar(value: _progressVal),
              const SizedBox(height: 16.0),
              Text(
                context.tr(
                  'مؤشر التحميل الدائري الرسمي (Meayar Spinner):',
                  'Official circular spinner (Meayar Spinner):',
                ),
                style: typography.textSmMedium.copyWith(
                  color: colors.textSecondary,
                ),
              ),
              const SizedBox(height: 8.0),
              const Row(
                children: [
                  MeayarSpinner(size: MeayarSpinnerSize.xs),
                  SizedBox(width: 16.0),
                  MeayarSpinner(size: MeayarSpinnerSize.sm),
                  SizedBox(width: 16.0),
                  MeayarSpinner(size: MeayarSpinnerSize.md),
                  SizedBox(width: 16.0),
                  MeayarSpinner(size: MeayarSpinnerSize.lg),
                  SizedBox(width: 16.0),
                  MeayarSpinner(size: MeayarSpinnerSize.xl),
                ],
              ),
              const SizedBox(height: 12.0),
              MeayarSpinner(
                size: MeayarSpinnerSize.sm,
                label: context.tr(
                  'جاري التحقق من الهوية الرقمية...',
                  'Verifying your digital identity...',
                ),
              ),
              const SizedBox(height: 12.0),
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: colors.backgroundBrand,
                  borderRadius: BorderRadius.circular(8.0),
                ),
                padding: const EdgeInsets.all(12.0),
                child: MeayarSpinner(
                  size: MeayarSpinnerSize.sm,
                  label: context.tr(
                    'نمط التحميل المعكوس (Inverse Spinner on Brand Surface)',
                    'Inverse spinner on a brand surface',
                  ),
                  isInverse: true,
                ),
              ),
              const SizedBox(height: 16.0),
              Text(
                context.tr(
                  'الهيكل العظمي النابض (Skeleton Loader):',
                  'Pulsing skeleton loader:',
                ),
                style: typography.textSmMedium.copyWith(
                  color: colors.textSecondary,
                ),
              ),
              const SizedBox(height: 8.0),
              const Row(
                children: [
                  MeayarSkeleton(width: 44.0, height: 44.0),
                  SizedBox(width: 12.0),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        FractionallySizedBox(
                          widthFactor: 0.7,
                          child: MeayarSkeleton(height: 14.0),
                        ),
                        SizedBox(height: 8.0),
                        FractionallySizedBox(
                          widthFactor: 0.9,
                          child: MeayarSkeleton(height: 10.0),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 24.0),

        // 17. Avatars & Badges
        MeayarCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.tr(
                  'الصور الرمزية والشارات (Avatars & Badges)',
                  'Avatars & Badges',
                ),
                style: typography.heading2xs.copyWith(
                  color: colors.textPrimary,
                ),
              ),
              const SizedBox(height: 16.0),
              Row(
                children: [
                  MeayarAvatar(
                    name: context.tr('عمر الخيام', 'Omar Khayyam'),
                    size: MeayarAvatarSize.xl,
                    status: MeayarPresenceStatus.online,
                  ),
                  const SizedBox(width: 12.0),
                  MeayarAvatar(
                    name: context.tr('سارة أحمد', 'Sara Ahmad'),
                    size: MeayarAvatarSize.lg,
                    status: MeayarPresenceStatus.busy,
                  ),
                  const SizedBox(width: 12.0),
                  MeayarAvatar(
                    name: context.tr('محمد دمشقي', 'Mohammad Dimashqi'),
                    size: MeayarAvatarSize.md,
                    status: MeayarPresenceStatus.offline,
                  ),
                  const SizedBox(width: 12.0),
                  MeayarAvatar(
                    name: context.tr('نور الهدى', 'Nour Al-Huda'),
                    size: MeayarAvatarSize.sm,
                  ),
                  const SizedBox(width: 12.0),
                  MeayarAvatar(
                    name: context.tr('حلب', 'Aleppo'),
                    size: MeayarAvatarSize.xs,
                  ),
                ],
              ),
              const SizedBox(height: 16.0),
              Row(
                children: [
                  Text(
                    context.tr('شارات التنبيهات:', 'Notification badges:'),
                    style: typography.textSmMedium.copyWith(
                      color: colors.textSecondary,
                    ),
                  ),
                  const SizedBox(width: 12.0),
                  const MeayarBadge(count: 3),
                  const SizedBox(width: 8.0),
                  MeayarBadge(
                    count: 42,
                    containerColor: colors.backgroundBrand,
                  ),
                  const SizedBox(width: 8.0),
                  const MeayarBadge(count: 150),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 24.0),

        // 18. Empty State Section
        MeayarCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.tr('الحالات الفارغة (Empty State)', 'Empty State'),
                style: typography.heading2xs.copyWith(
                  color: colors.textPrimary,
                ),
              ),
              const SizedBox(height: 16.0),
              MeayarEmptyState(
                title: context.tr(
                  'لا توجد معاملات سابقة',
                  'No previous requests',
                ),
                description: context.tr(
                  'لم تقم بتقديم أي طلبات عبر المنظومة بعد. يمكنك بدء معاملة جديدة بالضغط على الزر أدناه.',
                  'You have not submitted any requests yet. Start a new one with the button below.',
                ),
                type: MeayarEmptyStateType.noData,
                actionText: context.tr('تقديم طلب جديد', 'New request'),
                onAction: () {},
              ),
              const SizedBox(height: 12.0),
              const MeayarDivider(),
              const SizedBox(height: 12.0),
              MeayarEmptyState(
                title: context.tr(
                  'لا توجد نتائج مطابقة',
                  'No matching results',
                ),
                description: context.tr(
                  'لم نتمكن من العثور على أي نتائج لكلمة البحث المدخلة. يرجى تجربة عبارات بحث بديلة.',
                  'We found nothing for your search. Try different words.',
                ),
                type: MeayarEmptyStateType.noResults,
                actionText: context.tr('مسح البحث', 'Clear search'),
                onAction: () {},
              ),
              const SizedBox(height: 12.0),
              const MeayarDivider(),
              const SizedBox(height: 12.0),
              MeayarEmptyState(
                title: context.tr(
                  'فشل في تحميل البيانات',
                  'Failed to load data',
                ),
                description: context.tr(
                  'حدث خطأ أثناء الاتصال بالخادم الحكومي. يرجى التحقق من اتصال الإنترنت والمحاولة مجدداً.',
                  'Could not reach the government server. Check your internet connection and try again.',
                ),
                type: MeayarEmptyStateType.error,
                actionText: context.tr('إعادة المحاولة', 'Retry'),
                onAction: () {},
              ),
            ],
          ),
        ),
        const SizedBox(height: 24.0),

        // 19. Brand Alerts
        MeayarCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.tr('تنبيهات معيار الرسمية', 'Official MEAYAR Alerts'),
                style: typography.heading2xs.copyWith(
                  color: colors.textPrimary,
                ),
              ),
              const SizedBox(height: 16.0),
              MeayarAlert(
                title: context.tr(
                  'تنبيه رئيسي (Style=Primary)',
                  'Primary alert (Style=Primary)',
                ),
                description: context.tr(
                  'تنبيه رسمي بارز بخلفية الأخضر السوري الأساسي #094239.',
                  'A prominent official alert on the primary Syrian green #094239.',
                ),
                variant: MeayarAlertStyle.primary,
                onClose: () {},
              ),
              const SizedBox(height: 12.0),
              MeayarAlert(
                title: context.tr(
                  'تنبيه ثانوي (Style=Secondary)',
                  'Secondary alert (Style=Secondary)',
                ),
                description: context.tr(
                  'تنبيه هادئ بخلفية الأخضر المخفف #D8DFDE.',
                  'A calm alert on a light green background #D8DFDE.',
                ),
                variant: MeayarAlertStyle.secondary,
                onClose: () {},
              ),
              const SizedBox(height: 12.0),
              MeayarAlert(
                title: context.tr(
                  'تنبيه محايد (Style=Neutral)',
                  'Neutral alert (Style=Neutral)',
                ),
                description: context.tr(
                  'تنبيه رمادي للملاحظات التنظيمية العامة.',
                  'A gray alert for general administrative notes.',
                ),
                variant: MeayarAlertStyle.neutral,
                onClose: () {},
              ),
              const SizedBox(height: 12.0),
              MeayarAlert(
                title: context.tr(
                  'تنبيه بسيط (Style=Simple)',
                  'Simple alert (Style=Simple)',
                ),
                description: context.tr(
                  'تنبيه بإطار خفيف وبدون خلفية ملونة للملاحظات الخفيفة.',
                  'A light outline with no background color, for minor notes.',
                ),
                variant: MeayarAlertStyle.simple,
                onClose: () {},
              ),
            ],
          ),
        ),
        const SizedBox(height: 24.0),

        // 20. Semantic Toasts (Success, Error, Warning, Info)
        MeayarCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.tr('الإشعارات العائمة', 'Toasts'),
                style: typography.heading2xs.copyWith(
                  color: colors.textPrimary,
                ),
              ),
              const SizedBox(height: 16.0),
              MeayarToast(
                title: context.tr('نجاح العملية', 'Success'),
                description: context.tr(
                  'تم حفظ التغييرات وتحديث السجل الرقمي.',
                  'Your changes were saved and the digital record updated.',
                ),
                type: MeayarToastType.success,
                onClose: () {},
              ),
              const SizedBox(height: 12.0),
              MeayarToast(
                title: context.tr('تنبيه تنفيذي', 'Action required'),
                description: context.tr(
                  'يرجى تسديد الرسوم خلال المهلة القانونية المحددة.',
                  'Pay the fees within the legal deadline.',
                ),
                type: MeayarToastType.warning,
                onClose: () {},
              ),
            ],
          ),
        ),
        const SizedBox(height: 24.0),

        // 20b. Tooltips
        MeayarCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.tr('التلميحات العائمة (Tooltips)', 'Tooltips'),
                style: typography.heading2xs.copyWith(
                  color: colors.textPrimary,
                ),
              ),
              const SizedBox(height: 4.0),
              Text(
                context.tr(
                  'عناصر إرشادية سريعة توفر شروحات سياقية للحقول والرموز بتصميم معيار الداكن المتباين:',
                  'Quick hints that explain fields and icons in context, in the high-contrast dark MEAYAR style:',
                ),
                style: typography.textSm.copyWith(color: colors.textSecondary),
              ),
              const SizedBox(height: 16.0),
              Row(
                children: [
                  Text(
                    context.tr('فقاعة التلميح القياسية:', 'Standard tooltip:'),
                    style: typography.textSmMedium.copyWith(
                      color: colors.textSecondary,
                    ),
                  ),
                  const SizedBox(width: 8.0),
                  Flexible(
                    child: MeayarTooltip(
                      message: context.tr(
                        'الرقم الوطني يتألف من 11 خانة رقمية',
                        'The national number has 11 digits',
                      ),
                      icon: MeayarIcons.info,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16.0),
              Row(
                children: [
                  Text(
                    context.tr(
                      'عنصر تفاعلي (انقر للإظهار):',
                      'Interactive (tap to show):',
                    ),
                    style: typography.textSmMedium.copyWith(
                      color: colors.textSecondary,
                    ),
                  ),
                  const SizedBox(width: 12.0),
                  MeayarTooltipBox(
                    tooltipText: context.tr(
                      'رمز التحقق يرسل عبر الرسائل القصيرة SMS',
                      'The verification code is sent by SMS',
                    ),
                    icon: MeayarIcons.helpOutline,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10.0,
                        vertical: 6.0,
                      ),
                      decoration: BoxDecoration(
                        color: colors.backgroundSubtle,
                        borderRadius: BorderRadius.circular(6.0),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            MeayarIcons.helpOutline,
                            size: 16.0,
                            color: colors.iconBrand,
                          ),
                          const SizedBox(width: 4.0),
                          Text(
                            context.tr('شرح رمز التحقق', 'About the code'),
                            style: typography.textXsMedium.copyWith(
                              color: colors.textBrand,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 24.0),

        // 21. Snackbars (MeayarSnackbar)
        MeayarCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.tr('أشرطة التنبيه المحمولة (Snackbars)', 'Snackbars'),
                style: typography.heading2xs.copyWith(
                  color: colors.textPrimary,
                ),
              ),
              const SizedBox(height: 16.0),
              Text(
                context.tr(
                  'النمط المعكوس القياسي مع زر الإجراء (Inverse with Action):',
                  'Inverse with action:',
                ),
                style: typography.textSmMedium.copyWith(
                  color: colors.textSecondary,
                ),
              ),
              const SizedBox(height: 8.0),
              MeayarSnackbarWidget(
                message: context.tr(
                  'تم أرشفة المعاملة بنجاح',
                  'Request archived',
                ),
                actionLabel: context.tr('تراجع', 'Undo'),
                onAction: () {},
                variant: MeayarSnackbarStyle.inverse,
              ),
              const SizedBox(height: 16.0),
              Text(
                context.tr(
                  'نمط الهوية السورية مع زر الإغلاق (Brand Style):',
                  'Brand style with close button:',
                ),
                style: typography.textSmMedium.copyWith(
                  color: colors.textSecondary,
                ),
              ),
              const SizedBox(height: 8.0),
              MeayarSnackbarWidget(
                message: context.tr(
                  'تم تقديم الطلب إلى وزارة الصحة برقم مرجعي #94821',
                  'Request sent to the Ministry of Health, reference #94821',
                ),
                actionLabel: context.tr('عرض التفاصيل', 'View details'),
                onAction: () {},
                onClose: () {},
                variant: MeayarSnackbarStyle.brand,
              ),
              const SizedBox(height: 16.0),
              Text(
                context.tr(
                  'تجربة إظهار شريط التنبيه الفعلي في التطبيق (Interactive Triggers):',
                  'Try a real snackbar:',
                ),
                style: typography.textSmMedium.copyWith(
                  color: colors.textSecondary,
                ),
              ),
              const SizedBox(height: 8.0),
              Wrap(
                spacing: 8.0,
                runSpacing: 8.0,
                children: [
                  MeayarButton(
                    text: context.tr(
                      'شريط أخضر رسمي (Brand)',
                      'Official green (Brand)',
                    ),
                    size: MeayarButtonSize.sm,
                    variant: MeayarButtonVariant.primary,
                    onPressed: () {
                      MeayarSnackbar.show(
                        context,
                        message: context.tr(
                          'تم حفظ التعديلات في السجل الرقمي السوري بنجاح',
                          'Changes saved to the Syrian digital record',
                        ),
                        actionLabel: context.tr('عرض', 'View'),
                        variant: MeayarSnackbarStyle.brand,
                        icon: Icon(
                          MeayarIcons.checkCircle,
                          size: 20.0,
                          color: colors.textInverse,
                        ),
                      );
                    },
                  ),
                  MeayarButton(
                    text: context.tr('شريط داكن (Inverse)', 'Dark (Inverse)'),
                    size: MeayarButtonSize.sm,
                    variant: MeayarButtonVariant.secondary,
                    onPressed: () {
                      MeayarSnackbar.show(
                        context,
                        message: context.tr(
                          'إشعار نظام: تم تحديث البيانات بنجاح',
                          'System notice: data updated',
                        ),
                        actionLabel: context.tr('حسناً', 'OK'),
                        variant: MeayarSnackbarStyle.inverse,
                        icon: Icon(
                          MeayarIcons.info,
                          size: 20.0,
                          color: colors.textInverse,
                        ),
                      );
                    },
                  ),
                  MeayarButton(
                    text: context.tr('شريط مع تراجع (Undo)', 'With undo'),
                    size: MeayarButtonSize.sm,
                    variant: MeayarButtonVariant.outlined,
                    onPressed: () {
                      MeayarSnackbar.show(
                        context,
                        message: context.tr(
                          'تم نقل المعاملة إلى سلة المحذوفات',
                          'Request moved to trash',
                        ),
                        actionLabel: context.tr('تراجع', 'Undo'),
                        variant: MeayarSnackbarStyle.brand,
                        onAction: () {
                          MeayarSnackbar.show(
                            context,
                            message: context.tr(
                              'تم التراجع عن الحذف بنجاح',
                              'Deletion undone',
                            ),
                            variant: MeayarSnackbarStyle.inverse,
                          );
                        },
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 24.0),

        // 22. Modal Dialog Prompt
        MeayarCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.tr(
                  'النوافذ المنبثقة (Modals & Dialogs)',
                  'Modals & Dialogs',
                ),
                style: typography.heading2xs.copyWith(
                  color: colors.textPrimary,
                ),
              ),
              const SizedBox(height: 16.0),
              MeayarButton(
                text: context.tr(
                  'فتح نافذة التأكيد (Show Dialog)',
                  'Show confirmation dialog',
                ),
                size: MeayarButtonSize.md,
                variant: MeayarButtonVariant.primary,
                onPressed: () {
                  MeayarDialog.show(
                    context: context,
                    title: context.tr(
                      'تأكيد إرسال المعاملة',
                      'Confirm submission',
                    ),
                    description: context.tr(
                      'هل أنت متأكد من رغبتك في إرسال طلب تجديد البطاقة الشخصية؟ لن تتمكن من تعديل البيانات بعد الإرسال.',
                      'Submit the ID card renewal request? You cannot edit the details after sending it.',
                    ),
                    confirmText: context.tr('نعم، إرسال الطلب', 'Yes, submit'),
                    cancelText: context.tr('مراجعة البيانات', 'Review details'),
                    icon: const Icon(MeayarIcons.document, size: 24.0),
                    onConfirm: () {},
                  );
                },
              ),
            ],
          ),
        ),
        const SizedBox(height: 24.0),

        // 22b. Cookie Consent & Privacy Notice
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4.0),
              child: Text(
                context.tr(
                  'شريط ملفات تعريف الارتباط والخصوصية (Cookie Consent Banner)',
                  'Cookie Consent Banner',
                ),
                style: typography.heading2xs.copyWith(
                  color: colors.textPrimary,
                ),
              ),
            ),
            const SizedBox(height: 8.0),
            if (_showCookieConsentDemo)
              MeayarCookieConsent(
                onAcceptAll: () =>
                    setState(() => _showCookieConsentDemo = false),
                onCustomize: () => MeayarSnackbar.show(
                  context,
                  message: context.tr(
                    'هنا تفتح صفحة إعدادات الخصوصية في تطبيقك',
                    'Your app\'s privacy settings page opens here',
                  ),
                ),
                onDecline: () => setState(() => _showCookieConsentDemo = false),
              )
            else
              MeayarCard(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      context.tr(
                        'تم قبول إعدادات الخصوصية بنجاح',
                        'Privacy settings accepted',
                      ),
                      style: typography.textSmMedium.copyWith(
                        color: colors.textSuccess,
                      ),
                    ),
                    MeayarButton(
                      text: context.tr('إعادة عرض الشريط', 'Show banner again'),
                      size: MeayarButtonSize.sm,
                      variant: MeayarButtonVariant.outlined,
                      onPressed: () =>
                          setState(() => _showCookieConsentDemo = true),
                    ),
                  ],
                ),
              ),
          ],
        ),
        const SizedBox(height: 24.0),

        // 23. File Upload Dropzone
        MeayarCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.tr(
                  'رفع المرفقات والمستندات (File Upload)',
                  'File Upload',
                ),
                style: typography.heading2xs.copyWith(
                  color: colors.textPrimary,
                ),
              ),
              const SizedBox(height: 16.0),
              MeayarFileUpload(
                label: context.tr(
                  'المستندات الثبوتية المطلوبة',
                  'Required supporting documents',
                ),
                isMandatory: true,
                hintText: context.tr(
                  'ملفات PDF أو صور JPG/PNG بحد أقصى 10 ميغابايت',
                  'PDF files or JPG/PNG images, up to 10 MB',
                ),
                files: [
                  for (final f in _uploadedFiles)
                    MeayarFileItem(
                      id: f.id,
                      name: context.tr(f.ar, f.en),
                      sizeString: f.size,
                      progress: f.progress,
                    ),
                ],
                onSelectFiles: () {
                  final n = _uploadedFiles.length + 1;
                  setState(() {
                    _uploadedFiles = [
                      ..._uploadedFiles,
                      (
                        id: DateTime.now().millisecondsSinceEpoch.toString(),
                        ar: 'تقرير_طبي_معتمد_$n.pdf',
                        en: 'medical_report_$n.pdf',
                        size: '1.8 MB',
                        progress: 1.0,
                      ),
                    ];
                  });
                },
                onRemoveFile: (fileToRemove) {
                  setState(() {
                    _uploadedFiles = _uploadedFiles
                        .where((f) => f.id != fileToRemove.id)
                        .toList();
                  });
                },
              ),
              const SizedBox(height: 16.0),
              const MeayarDivider(),
              const SizedBox(height: 16.0),
              Text(
                context.tr(
                  'صفوف الملفات المرفقة بحالاتها المختلفة (Attached File Row States):',
                  'Attached file row states:',
                ),
                style: typography.textSmMedium.copyWith(
                  color: colors.textSecondary,
                ),
              ),
              const SizedBox(height: 12.0),
              Column(
                children: [
                  MeayarAttachedFileRow(
                    file: MeayarFileItem(
                      id: 'demo-success',
                      name: context.tr(
                        'البطاقة_الشخصية_الوجه_الأمامي.pdf',
                        'ID_card_front.pdf',
                      ),
                      sizeString: '2.4 MB',
                      progress: 1.0,
                    ),
                    onRemove: () {},
                  ),
                  const SizedBox(height: 8.0),
                  MeayarAttachedFileRow(
                    file: MeayarFileItem(
                      id: 'demo-progress',
                      name: context.tr(
                        'صورة_سند_الإقامة.jpg',
                        'residence_permit_photo.jpg',
                      ),
                      sizeString: '4.1 MB',
                      progress: 0.65,
                    ),
                    onRemove: () {},
                  ),
                  const SizedBox(height: 8.0),
                  MeayarAttachedFileRow(
                    file: MeayarFileItem(
                      id: 'demo-error',
                      name: context.tr(
                        'مستند_غير_صالح.exe',
                        'invalid_document.exe',
                      ),
                      sizeString: '14.2 MB',
                      isError: true,
                      errorMessage: context.tr(
                        'نوع الملف غير مدعوم أو تجاوز الحد المسموح (10 MB)',
                        'Unsupported file type or over the 10 MB limit',
                      ),
                    ),
                    onRemove: () {},
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 24.0),

        // 24. Data Table
        MeayarCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.tr(
                  'جداول البيانات الحكومية (Data Tables)',
                  'Data Tables',
                ),
                style: typography.heading2xs.copyWith(
                  color: colors.textPrimary,
                ),
              ),
              const SizedBox(height: 16.0),
              MeayarTable<Map<String, dynamic>>(
                columns: [
                  MeayarColumn<Map<String, dynamic>>(
                    title: context.tr('رقم المعاملة', 'Request no.'),
                    width: 100.0,
                    cellBuilder: (item) => Text(
                      item['id'] as String,
                      style: typography.textXsMedium.copyWith(
                        color: colors.textBrand,
                      ),
                    ),
                  ),
                  MeayarColumn<Map<String, dynamic>>(
                    title: context.tr('نوع الخدمة', 'Service'),
                    cellBuilder: (item) => Text(
                      item['service'] as String,
                      style: typography.textXsMedium.copyWith(
                        color: colors.textPrimary,
                      ),
                    ),
                  ),
                  MeayarColumn<Map<String, dynamic>>(
                    title: context.tr('حالة الطلب', 'Status'),
                    width: 105.0,
                    cellBuilder: (item) => MeayarTag(
                      text: item['status'] as String,
                      color: item['color'] as MeayarTagColor,
                      hierarchy: MeayarTagHierarchy.secondary,
                      size: MeayarTagSize.small,
                    ),
                  ),
                ],
                items: [
                  {
                    'id': 'SY-94821',
                    'service': context.tr(
                      'حجز موعد عيادة',
                      'Clinic appointment',
                    ),
                    'status': context.tr('مكتمل', 'Completed'),
                    'color': MeayarTagColor.green,
                  },
                  {
                    'id': 'SY-94819',
                    'service': context.tr(
                      'شهادة صحية دولية',
                      'International health certificate',
                    ),
                    'status': context.tr('قيد التدقيق', 'Under review'),
                    'color': MeayarTagColor.yellow,
                  },
                  {
                    'id': 'SY-93402',
                    'service': context.tr(
                      'تجديد بطاقة صحية',
                      'Health card renewal',
                    ),
                    'status': context.tr('بانتظار الرسوم', 'Awaiting fees'),
                    'color': MeayarTagColor.gold,
                  },
                  {
                    'id': 'SY-91024',
                    'service': context.tr(
                      'شكوى إدارية',
                      'Administrative complaint',
                    ),
                    'status': context.tr('مرفوض', 'Rejected'),
                    'color': MeayarTagColor.red,
                  },
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 24.0),

        // 25. Inline Calendar Grid
        MeayarCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.tr(
                  'التقويم الشبكي المباشر (Inline Calendar)',
                  'Inline Calendar',
                ),
                style: typography.heading2xs.copyWith(
                  color: colors.textPrimary,
                ),
              ),
              const SizedBox(height: 16.0),
              MeayarTabs(
                tabs: [
                  context.tr('ميلادي (Gregorian)', 'Gregorian'),
                  context.tr('هجري (Hijri)', 'Hijri'),
                ],
                selectedIndex: _selectedCalendarTypeIndex,
                onTabSelected: (idx) {
                  setState(() {
                    _selectedCalendarTypeIndex = idx;
                  });
                },
                variant: MeayarTabStyle.pill,
              ),
              const SizedBox(height: 12.0),
              Text(
                _selectedCalendarTypeIndex == 0
                    ? context.tr(
                        'تاريخ الموعد المحدد (ميلادي): ${_calSelectedDate.day}/${_calSelectedDate.month}/${_calSelectedDate.year}',
                        'Appointment date (Gregorian): ${_calSelectedDate.day}/${_calSelectedDate.month}/${_calSelectedDate.year}',
                      )
                    : context.tr(
                            'تاريخ الموعد المحدد (هجري): ',
                            'Appointment date (Hijri): ',
                          ) +
                          HijriDate.fromGregorian(_calSelectedDate).format(
                            inArabic:
                                Localizations.localeOf(context).languageCode ==
                                'ar',
                          ),
                style: typography.textSmMedium.copyWith(
                  color: colors.textBrand,
                ),
              ),
              const SizedBox(height: 12.0),
              MeayarCalendar(
                selectedDate: _calSelectedDate,
                calendarType: _selectedCalendarTypeIndex == 0
                    ? MeayarCalendarType.gregorian
                    : MeayarCalendarType.hijri,
                onDateSelected: (d) => setState(() => _calSelectedDate = d),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24.0),

        // 26. Accessibility Toolbar
        MeayarCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.tr(
                  'شريط سهولة الاستخدام (Accessibility Toolbar)',
                  'Accessibility Toolbar',
                ),
                style: typography.heading2xs.copyWith(
                  color: colors.textPrimary,
                ),
              ),
              const SizedBox(height: 16.0),
              MeayarAccessibilityToolbar(
                onFontScaleDecrease: () {},
                onFontScaleReset: () {},
                onFontScaleIncrease: () {},
                isHighContrast: highContrast.value,
                onToggleHighContrast: (v) =>
                    setState(() => highContrast.value = v),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24.0),

        // 27. Navigation Drawer & Side Nav
        MeayarCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.tr(
                  'القائمة الجانبية والشريط الملاحي (Drawer & Side Nav)',
                  'Drawer & Side Nav',
                ),
                style: typography.heading2xs.copyWith(
                  color: colors.textPrimary,
                ),
              ),
              const SizedBox(height: 16.0),
              Text(
                context.tr(
                  'القائمة التفاعلية المنزلقة (Interactive Modal Navigation Drawer):',
                  'Interactive modal navigation drawer:',
                ),
                style: typography.textSmMedium.copyWith(
                  color: colors.textSecondary,
                ),
              ),
              const SizedBox(height: 8.0),
              MeayarButton(
                text: context.tr(
                  'فتح القائمة الجانبية (Open Navigation Drawer)',
                  'Open navigation drawer',
                ),
                leading: const Icon(MeayarIcons.menu, size: 18.0),
                variant: MeayarButtonVariant.primary,
                onPressed: widget.onOpenDrawer,
              ),
              const SizedBox(height: 16.0),
              Text(
                context.tr(
                  'المعاينة المباشرة لمحتوى القائمة (In-Card Content Preview):',
                  'In-card drawer content preview:',
                ),
                style: typography.textSmMedium.copyWith(
                  color: colors.textSecondary,
                ),
              ),
              const SizedBox(height: 8.0),
              SizedBox(
                height: 540.0,
                child: Container(
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                  foregroundDecoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12.0),
                    border: Border.all(color: colors.borderSubtle, width: 1.0),
                  ),
                  child: MeayarDrawerContent(
                    useSafeArea: false,
                    width: double.infinity,
                    items: drawerNavItems,
                    onItemSelected: (item) =>
                        setState(() => _selectedDrawerItem = item.id),
                    userName: context.tr('حمزة الخطيب', 'Hamza Al-Khatib'),
                    userNationalId: '01030094821',
                    onLogout: () {},
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
