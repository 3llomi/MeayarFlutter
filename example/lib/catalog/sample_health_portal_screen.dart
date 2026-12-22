import 'package:material_ui/material_ui.dart';
import 'package:meayar_flutter/meayar.dart';
import '../tr.dart';

/// Syrian Ministry of Health (وزارة الصحة) Portal Screen.
class HealthServicePortalScreen extends StatefulWidget {
  const HealthServicePortalScreen({
    super.key,
    this.onOpenDrawer,
  });

  final VoidCallback? onOpenDrawer;

  @override
  State<HealthServicePortalScreen> createState() => _HealthServicePortalScreenState();
}

class _HealthServicePortalScreenState extends State<HealthServicePortalScreen> {
  String _searchQuery = '';
  int _selectedFilterTab = 0;
  List<String> get _filterTabs => [context.tr('الكل', 'All'), context.tr('المواعيد', 'Appointments'), context.tr('الشهادات', 'Certificates'), context.tr('اللقاحات', 'Vaccines'), context.tr('الشكاوى', 'Complaints')];

  void _openServiceApplicationDialog(BuildContext context, String serviceTitle) {
    String nationalId = '';
    String phoneNumber = '';
    bool isSubmitted = false;

    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            final meayar = context.meayar;
            final colors = meayar.colors;
            final typography = meayar.typography;

            return MeayarDialog(
              title: serviceTitle,
              description: !isSubmitted ? context.tr('يرجى تعبئة البيانات المطلوبة لبدء معاملتك الرسمية.', 'Fill in the details to start your official request.') : null,
              icon: Icon(
                !isSubmitted ? MeayarIcons.document : MeayarIcons.checkCircle,
                color: colors.iconBrand,
                size: 24.0,
              ),
              confirmText: !isSubmitted ? context.tr('متابعة الطلب', 'Continue') : context.tr('إغلاق', 'Close'),
              cancelText: !isSubmitted ? context.tr('إلغاء', 'Cancel') : null,
              content: !isSubmitted
                  ? Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        MeayarTextField(
                          label: context.tr('الرقم الوطني', 'National number'),
                          isMandatory: true,
                          placeholder: context.tr('11 رقماً — مثال: 01010101010', '11 digits, e.g. 01010101010'),
                          forceLtrContent: true,
                          onChanged: (val) => nationalId = val,
                          leading: const Icon(MeayarIcons.user),
                        ),
                        const SizedBox(height: 14.0),
                        MeayarTextField(
                          label: context.tr('رقم الهاتف المحمول', 'Mobile number'),
                          isMandatory: true,
                          placeholder: '09xxxxxxxx',
                          forceLtrContent: true,
                          helperText: context.tr('سيصلك رمز تحقق عبر رسالة نصية قصيرة SMS', 'You will receive a verification code by SMS'),
                          onChanged: (val) => phoneNumber = val,
                          leading: const Icon(MeayarIcons.phone),
                        ),
                      ],
                    )
                  : Container(
                      padding: const EdgeInsets.all(12.0),
                      decoration: BoxDecoration(
                        color: colors.backgroundSuccessSubtle,
                        borderRadius: meayar.shapes.small,
                      ),
                      child: Text(
                        context.tr('تم قيد طلبك برقم مرجعي #SY-94821. سنرسل إشعاراً عند استكمال المعالجة.', 'Your request was registered with reference #SY-94821. We will notify you when processing is done.'),
                        style: typography.textSm.copyWith(color: colors.textSuccess),
                      ),
                    ),
              onConfirm: () {
                if (!isSubmitted) {
                  if (nationalId.isNotEmpty && phoneNumber.isNotEmpty) {
                    setDialogState(() => isSubmitted = true);
                  }
                } else {
                  Navigator.of(dialogContext).pop();
                }
              },
              onCancel: () {
                Navigator.of(dialogContext).pop();
              },
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final meayar = context.meayar;
    final colors = meayar.colors;
    final typography = meayar.typography;

    return Stack(
      children: [
        ListView(
            padding: const EdgeInsets.only(bottom: 96.0),
            children: [
              // 1. Official Syrian Banner
              const MeayarOfficialBanner(),

              // 2. Top App Bar
              MeayarTopAppBar(
                title: context.tr('وزارة الصحة', 'Ministry of Health'),
                subtitle: context.tr('الجمهورية العربية السورية — بوابة الرعاية الصحية', 'Syrian Arab Republic — Healthcare Portal'),
                leading: IconButton(
                  icon: const Icon(MeayarIcons.menu),
                  onPressed: widget.onOpenDrawer ?? () => MeayarNavigationDrawer.of(context)?.open(),
                  tooltip: context.tr('القائمة الرئيسية', 'Main menu'),
                ),
              ),

              // 3. Hero Section & Search
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.tr('دليل الخدمات الصحية الموحد', 'Health Services Directory'),
                      style: typography.headingSm.copyWith(color: colors.textPrimary),
                    ),
                    const SizedBox(height: 4.0),
                    Text(
                      context.tr('احصل على خدمات المشافي، الرعاية الأولية، والشهادات الطبية الرسمية إلكترونياً.', 'Get hospital services, primary care and official medical certificates online.'),
                      style: typography.textSm.copyWith(color: colors.textSecondary),
                    ),
                    const SizedBox(height: 16.0),
                    MeayarTextField(
                      initialValue: _searchQuery,
                      onChanged: (val) => setState(() => _searchQuery = val),
                      placeholder: context.tr('ابحث عن خدمة، لقاح، مركز صحي، أو مستشفى...', 'Search for a service, vaccine, clinic or hospital...'),
                      trailing: Icon(MeayarIcons.search, size: 20.0, color: colors.iconSecondary),
                    ),
                  ],
                ),
              ),

              // 4. Quick Service Filter Tabs (Pill style)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 6.0),
                child: MeayarTabs(
                  tabs: _filterTabs,
                  selectedIndex: _selectedFilterTab,
                  onTabSelected: (i) => setState(() => _selectedFilterTab = i),
                  variant: MeayarTabStyle.pill,
                ),
              ),

              // 5. Urgent Notice Banner
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                child: MeayarAlert(
                  title: context.tr('تنويه رسمي', 'Official notice'),
                  description: context.tr('تم تفعيل حجز المواعيد المسبقة للعيادات الخارجية والمشافي العامة في دمشق وحلب.', 'Advance booking is now open for outpatient clinics and public hospitals in Damascus and Aleppo.'),
                  variant: MeayarAlertStyle.secondary,
                ),
              ),

              // 6. Section Header
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      context.tr('الخدمات الإلكترونية المتاحة', 'Available e-services'),
                      style: typography.heading2xs.copyWith(color: colors.textPrimary),
                    ),
                    Text(
                      context.tr('3 خدمات متاحة', '3 services available'),
                      style: typography.textXsMedium.copyWith(color: colors.textBrand),
                    ),
                  ],
                ),
              ),

              // 7. Service Card 1
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 6.0),
                child: MeayarServiceCard(
                  title: context.tr('حجز موعد طبي في المراكز الصحية', 'Book a health center appointment'),
                  description: context.tr('خدمة لحجز مواعيد الفحص السريري، والعيادات التخصصية، ومتابعة الأمراض المزمنة.', 'Book clinical exams, specialist clinics and chronic disease follow-ups.'),
                  tagText: context.tr('خدمة فورية', 'Instant'),
                  tagColor: MeayarTagColor.green,
                  icon: MeayarIcons.calendar,
                  metaList: [
                    MeayarServiceMeta(icon: MeayarIcons.clock, label: context.tr('المدة', 'Duration'), value: context.tr('فوري', 'Instant')),
                    MeayarServiceMeta(icon: MeayarIcons.document, label: context.tr('الرسوم', 'Fees'), value: context.tr('مجاني', 'Free')),
                    MeayarServiceMeta(icon: MeayarIcons.building, label: context.tr('القناة', 'Channel'), value: context.tr('إلكتروني', 'Online')),
                  ],
                  onStartService: () => _openServiceApplicationDialog(
                    context,
                    context.tr('حجز موعد طبي في المراكز الصحية', 'Book a health center appointment'),
                  ),
                ),
              ),

              // 8. Service Card 2
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 6.0),
                child: MeayarServiceCard(
                  title: context.tr('إصدار الشهادة الصحية الدولية', 'International health certificate'),
                  description: context.tr('إصدار وتوثيق شهادة الخلو من الأمراض السارية وبطاقات التطعيم المعتمدة دولياً.', 'Issue and certify communicable disease clearance and internationally recognized vaccination cards.'),
                  tagText: context.tr('تتطلب فحص', 'Exam required'),
                  tagColor: MeayarTagColor.gold,
                  icon: MeayarIcons.document,
                  metaList: [
                    MeayarServiceMeta(icon: MeayarIcons.clock, label: context.tr('المدة', 'Duration'), value: context.tr('يومان عمل', '2 business days')),
                    MeayarServiceMeta(icon: MeayarIcons.document, label: context.tr('الرسوم', 'Fees'), value: context.tr('25,000 ل.س', 'SYP 25,000')),
                    MeayarServiceMeta(icon: MeayarIcons.building, label: context.tr('القناة', 'Channel'), value: context.tr('حضور شخصي', 'In person')),
                  ],
                  onStartService: () => _openServiceApplicationDialog(
                    context,
                    context.tr('إصدار الشهادة الصحية الدولية', 'International health certificate'),
                  ),
                ),
              ),

              // 9. Service Card 3
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 6.0),
                child: MeayarServiceCard(
                  title: context.tr('منظومة الشكاوى والمقترحات الصحية', 'Health complaints and suggestions'),
                  description: context.tr('تقديم ومتابعة الشكاوى المتعلقة بالخدمات الطبية، المرافق الصحية، وتوافر الأدوية.', 'File and track complaints about medical services, health facilities and medicine availability.'),
                  tagText: context.tr('متاح 24/7', 'Open 24/7'),
                  tagColor: MeayarTagColor.blue,
                  icon: MeayarIcons.info,
                  metaList: [
                    MeayarServiceMeta(icon: MeayarIcons.clock, label: context.tr('المدة', 'Duration'), value: context.tr('48 ساعة', '48 hours')),
                    MeayarServiceMeta(icon: MeayarIcons.document, label: context.tr('الرسوم', 'Fees'), value: context.tr('مجاني', 'Free')),
                    MeayarServiceMeta(icon: MeayarIcons.building, label: context.tr('القناة', 'Channel'), value: context.tr('إلكتروني', 'Online')),
                  ],
                  onStartService: () => _openServiceApplicationDialog(
                    context,
                    context.tr('منظومة الشكاوى والمقترحات الصحية', 'Health complaints and suggestions'),
                  ),
                ),
              ),
            ],
          ),
        ],
      );
  }
}
