import 'package:material_ui/material_ui.dart';
import '../../core/icons/meayar_icons.dart';
import '../../core/localization/meayar_localizations.dart';
import '../../core/theme/meayar_theme.dart';
import '../../core/widgets/meayar_tap_target.dart';
import '../../core/utils/hijri_date.dart';
import '../../core/utils/meayar_numbering.dart';
import '../feedback/meayar_dialog.dart';
import '../inputs/meayar_form_field_wrapper.dart';
import 'meayar_calendar.dart';
import '../../core/widgets/meayar_focus_ring.dart';

/// Official MEAYAR Date Picker input component.
/// Displays an interactive input box that opens a modal calendar on tap.
/// Full support for Gregorian & Islamic Hijri calendars.
/// Follows the app's ambient locale for calendar formatting with support for explicit custom [Locale].
/// UI labels and action buttons left null come from [MeayarLocalizations].
class MeayarDatePicker extends StatelessWidget {
  const MeayarDatePicker({
    super.key,
    required this.selectedDate,
    required this.onDateSelected,
    this.label,
    this.isMandatory = false,
    this.placeholder,
    this.dialogTitle,
    @Deprecated('Use confirmText instead.')
    this.confirmButtonText,
    @Deprecated('Use cancelText instead.')
    this.cancelButtonText,
    this.confirmText,
    this.cancelText,
    this.helperText,
    this.errorMessage,
    this.isError = false,
    this.enabled = true,
    this.calendarType = MeayarCalendarType.gregorian,
    this.locale,
    this.firstDayOfWeek,
    this.customMonthNames,
    this.customWeekdayLabels,
    this.numberingSystem = MeayarNumberingSystem.latin,
    this.hijriConverter,
    this.dateFormatter,
  });

  final DateTime? selectedDate;
  final ValueChanged<DateTime> onDateSelected;
  final String? label;
  final bool isMandatory;

  /// Defaults to [MeayarLocalizations.datePickerPlaceholder].
  final String? placeholder;
  final String? dialogTitle;
  @Deprecated('Use confirmText instead.')
  final String? confirmButtonText;
  @Deprecated('Use cancelText instead.')
  final String? cancelButtonText;
  final String? confirmText;
  final String? cancelText;
  final String? helperText;
  final String? errorMessage;
  final bool isError;
  final bool enabled;
  final MeayarCalendarType calendarType;
  final Locale? locale;
  final int? firstDayOfWeek;
  final List<String>? customMonthNames;

  /// Seven labels ordered Sunday to Saturday; [firstDayOfWeek] rotates them.
  final List<String>? customWeekdayLabels;

  /// Digits of the field text and the calendar.
  final MeayarNumberingSystem numberingSystem;

  /// Hijri conversion; defaults to [UmmAlQuraHijriConverter].
  final HijriConverter? hijriConverter;

  /// Replaces the whole field text. By default `yyyy/MM/dd`, with a هـ / AH
  /// marker for Hijri dates.
  final String Function(DateTime date)? dateFormatter;

  Locale _getEffectiveLocale(BuildContext context) {
    if (locale != null) {
      return locale!;
    }
    return Localizations.maybeLocaleOf(context) ??
        View.maybeOf(context)?.platformDispatcher.locale ??
        WidgetsBinding.instance.platformDispatcher.locale;
  }

  String _formatDate(DateTime date, Locale locale) {
    if (dateFormatter != null) return dateFormatter!(date);
    String ymd(int y, int m, int d) => numberingSystem.format(
        '$y/${m.toString().padLeft(2, '0')}/${d.toString().padLeft(2, '0')}');
    if (calendarType == MeayarCalendarType.hijri) {
      final h = (hijriConverter ?? const UmmAlQuraHijriConverter())
          .fromGregorian(date);
      final marker = locale.languageCode == 'ar' ? 'هـ' : 'AH';
      return '${ymd(h.hYear, h.hMonth, h.hDay)} $marker';
    }
    return ymd(date.year, date.month, date.day);
  }

  void _showCalendarDialog(BuildContext context, Locale effectiveLocale) {
    FocusScope.of(context).unfocus();
    DateTime tempDate = selectedDate ?? DateTime.now();
    final isHijri = calendarType == MeayarCalendarType.hijri;

    final loc = MeayarLocalizations.of(context);
    final effectiveDialogTitle = dialogTitle ??
        (isHijri ? loc.datePickerSelectDateHijri : loc.datePickerSelectDateGregorian);
    final effectiveConfirm = confirmText ?? confirmButtonText;
    final effectiveCancel = cancelText ?? cancelButtonText;

    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return MeayarDialog(
              title: effectiveDialogTitle,
              confirmText: effectiveConfirm,
              cancelText: effectiveCancel,
              pinActions: true,
              onConfirm: () {
                Navigator.of(dialogContext).pop();
                onDateSelected(tempDate);
              },
              onCancel: () {
                Navigator.of(dialogContext).pop();
              },
              content: MeayarCalendar(
                selectedDate: tempDate,
                calendarType: calendarType,
                locale: effectiveLocale,
                firstDayOfWeek: firstDayOfWeek,
                customMonthNames: customMonthNames,
                customWeekdayLabels: customWeekdayLabels,
                numberingSystem: numberingSystem,
                hijriConverter: hijriConverter,
                showBorder: false,
                onDateSelected: (newDate) {
                  setDialogState(() {
                    tempDate = newDate;
                  });
                },
              ),
            );
          },
        );
      },
    ).then((_) {
      FocusManager.instance.primaryFocus?.unfocus();
    });
  }

  @override
  Widget build(BuildContext context) {
    final meayar = context.meayar;
    final colors = meayar.colors;
    final typography = meayar.typography;

    final effectiveLocale = _getEffectiveLocale(context);
    final effectivePlaceholder = placeholder ?? MeayarLocalizations.of(context).datePickerPlaceholder;

    final hasError = isError || (errorMessage != null && errorMessage!.isNotEmpty);
    final borderColor = !enabled
        ? colors.borderSubtle
        : hasError
            ? colors.borderError
            : colors.borderDefault;

    return MeayarFormFieldWrapper(
      label: label,
      isMandatory: isMandatory,
      helperText: helperText,
      errorMessage: errorMessage,
      isError: isError,
      enabled: enabled,
      labelledByChild: true,
      child: MeayarTapTarget(child: MergeSemantics(child: Semantics(
        button: true,
        enabled: enabled,
        label: label,
        child: MeayarFocusRing(borderRadius: meayar.shapes.small, child: InkWell(
        onTap: enabled ? () => _showCalendarDialog(context, effectiveLocale) : null,
        borderRadius: meayar.shapes.small,
        child: Container(
          constraints: const BoxConstraints(minHeight: 44.0),
          padding: const EdgeInsets.symmetric(horizontal: 12.0),
          decoration: BoxDecoration(
            color: enabled ? colors.backgroundSubtle : colors.backgroundDisabled,
            borderRadius: meayar.shapes.small,
            border: Border.all(color: borderColor, width: hasError ? 1.5 : 1.0),
          ),
          child: Row(
            children: [
              Icon(
                MeayarIcons.calendar,
                color: enabled ? colors.iconSecondary : colors.iconDisabled,
                size: 20.0,
              ),
              const SizedBox(width: 8.0),
              Expanded(
                child: Text(
                  selectedDate != null ? _formatDate(selectedDate!, effectiveLocale) : effectivePlaceholder,
                  style: typography.textSm.copyWith(
                    color: !enabled
                        ? colors.textDisabled
                        : selectedDate != null
                            ? colors.textPrimary
                            : colors.textTertiary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ))))),
    );
  }
}
