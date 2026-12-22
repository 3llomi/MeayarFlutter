import 'umm_al_qura_data.dart';

/// Pure Dart Hijri Date representation and Gregorian <-> Hijri converter.
///
/// Uses the Umm al-Qura calendar for AH 1300-1600 and an arithmetic
/// approximation outside that range.
class HijriDate {
  HijriDate({
    required this.hYear,
    required this.hMonth,
    required this.hDay,
  });

  final int hYear;
  final int hMonth; // 1-12
  final int hDay;   // 1-30

  static const List<String> arabicMonths = [
    'محرم',
    'صفر',
    'ربيع الأول',
    'ربيع الآخر',
    'جمادى الأولى',
    'جمادى الآخرة',
    'رجب',
    'شعبان',
    'رمضان',
    'شوال',
    'ذو القعدة',
    'ذو الحجة',
  ];

  static const List<String> englishMonths = [
    'Muharram',
    'Safar',
    'Rabi\' al-Awwal',
    'Rabi\' al-Thani',
    'Jumada al-Ula',
    'Jumada al-Akhirah',
    'Rajab',
    'Sha\'ban',
    'Ramadan',
    'Shawwal',
    'Dhu al-Qi\'dah',
    'Dhu al-Hijjah',
  ];

  String get monthNameArabic => arabicMonths[(hMonth - 1).clamp(0, 11)];
  String get monthNameEnglish => englishMonths[(hMonth - 1).clamp(0, 11)];

  /// Converts a Gregorian DateTime into a HijriDate
  factory HijriDate.fromGregorian(DateTime date) {
    final day = _epochDay(date) - ummAlQuraFirstEpochDay;
    if (day < 0 || day >= _yearStarts.last) {
      return _julianDayToHijri(
          _gregorianToJulianDay(date.year, date.month, date.day));
    }
    // No year is longer than 355 days, so this never overshoots.
    var y = day ~/ 355;
    while (_yearStarts[y + 1] <= day) {
      y++;
    }
    var rest = day - _yearStarts[y];
    var month = 1;
    while (rest >= getDaysInMonth(ummAlQuraFirstYear + y, month)) {
      rest -= getDaysInMonth(ummAlQuraFirstYear + y, month);
      month++;
    }
    return HijriDate(
        hYear: ummAlQuraFirstYear + y, hMonth: month, hDay: rest + 1);
  }

  /// Converts this HijriDate back to a Gregorian DateTime
  DateTime toGregorian() {
    final y = hYear - ummAlQuraFirstYear;
    if (y < 0 || y >= ummAlQuraMonthMasks.length) {
      return _julianDayToGregorian(_hijriToJulianDay(hYear, hMonth, hDay));
    }
    var day = ummAlQuraFirstEpochDay + _yearStarts[y] + hDay - 1;
    for (var m = 1; m < hMonth; m++) {
      day += getDaysInMonth(hYear, m);
    }
    final utc =
        DateTime.fromMillisecondsSinceEpoch(day * _msPerDay, isUtc: true);
    return DateTime(utc.year, utc.month, utc.day);
  }

  /// Gets the number of days in a given Hijri month
  static int getDaysInMonth(int year, int month) {
    if (month < 1 || month > 12) return 30;
    final y = year - ummAlQuraFirstYear;
    if (y >= 0 && y < ummAlQuraMonthMasks.length) {
      return 29 + ((ummAlQuraMonthMasks[y] >> (month - 1)) & 1);
    }
    // Alternate months generally have 30 and 29 days, with leap year adjustment in 12th month
    if (month == 12) {
      final isLeap = ((11 * year + 14) % 30) < 11;
      return isLeap ? 30 : 29;
    }
    return month % 2 == 1 ? 30 : 29;
  }

  static const int _msPerDay = 86400000;

  static int _epochDay(DateTime date) =>
      DateTime.utc(date.year, date.month, date.day).millisecondsSinceEpoch ~/
      _msPerDay;

  /// Day offset of each table year from 1 Muharram 1300, plus the end offset.
  static final List<int> _yearStarts = () {
    final starts = <int>[0];
    for (final mask in ummAlQuraMonthMasks) {
      var length = 12 * 29;
      for (var m = 0; m < 12; m++) {
        length += (mask >> m) & 1;
      }
      starts.add(starts.last + length);
    }
    return starts;
  }();

  static double _gregorianToJulianDay(int year, int month, int day) {
    if (month <= 2) {
      year -= 1;
      month += 12;
    }
    final a = (year / 100).floor();
    final b = 2 - a + (a / 4).floor();
    return (365.25 * (year + 4716)).floor() +
        (30.6001 * (month + 1)).floor() +
        day +
        b -
        1524.5;
  }

  static DateTime _julianDayToGregorian(double jd) {
    final z = (jd + 0.5).floor();
    final f = (jd + 0.5) - z;
    int a;
    if (z < 2299161) {
      a = z;
    } else {
      final alpha = ((z - 1867216.25) / 36524.25).floor();
      a = z + 1 + alpha - (alpha / 4).floor();
    }
    final b = a + 1524;
    final c = ((b - 122.1) / 365.25).floor();
    final d = (365.25 * c).floor();
    final e = ((b - d) / 30.6001).floor();

    final day = b - d - (30.6001 * e).floor() + f;
    final month = e < 14 ? e - 1 : e - 13;
    final year = month > 2 ? c - 4716 : c - 4715;

    return DateTime(year, month, day.floor());
  }

  static HijriDate _julianDayToHijri(double jd) {
    final l = (jd + 0.5).floor() - 1948440 + 10632;
    final n = ((l - 1) / 10631).floor();
    final l2 = l - 10631 * n + 354;
    final j = ((10985 - l2) / 5316).floor() * ((50 * l2) / 17719).floor() +
        (l2 / 5670).floor() * ((43 * l2) / 15238).floor();
    final l3 = l2 -
        ((30 - j) / 15).floor() * ((17719 * j) / 50).floor() -
        (j / 16).floor() * ((15238 * j) / 43).floor() +
        29;
    final m = ((24 * l3) / 709).floor();
    final d = l3 - ((709 * m) / 24).floor();
    final y = 30 * n + j - 30;

    return HijriDate(
      hYear: y,
      hMonth: m.clamp(1, 12),
      hDay: d.clamp(1, 30),
    );
  }

  static double _hijriToJulianDay(int year, int month, int day) {
    return ((11 * year + 3) / 30).floor() +
        354 * year +
        30 * month -
        ((month - 1) / 2).floor() +
        day +
        1948440 -
        385;
  }

  String format({bool inArabic = true}) {
    final m = inArabic ? monthNameArabic : monthNameEnglish;
    final suffix = inArabic ? 'هـ' : 'AH';
    return '$hDay $m $hYear $suffix';
  }

  @override
  String toString() => '$hYear-$hMonth-$hDay AH';
}

/// Converts between Gregorian and Hijri dates.
///
/// Implement this and pass it as `hijriConverter` to `MeayarCalendar` or
/// `MeayarDatePicker` to follow a different Hijri authority.
abstract class HijriConverter {
  const HijriConverter();

  HijriDate fromGregorian(DateTime date);

  DateTime toGregorian(HijriDate date);

  /// Length of a Hijri month, derived from [toGregorian].
  int daysInMonth(int year, int month) {
    final start = toGregorian(HijriDate(hYear: year, hMonth: month, hDay: 1));
    final end = toGregorian(month == 12
        ? HijriDate(hYear: year + 1, hMonth: 1, hDay: 1)
        : HijriDate(hYear: year, hMonth: month + 1, hDay: 1));
    return DateTime.utc(end.year, end.month, end.day)
        .difference(DateTime.utc(start.year, start.month, start.day))
        .inDays;
  }
}

/// The default [HijriConverter], backed by [HijriDate].
class UmmAlQuraHijriConverter extends HijriConverter {
  const UmmAlQuraHijriConverter();

  @override
  HijriDate fromGregorian(DateTime date) => HijriDate.fromGregorian(date);

  @override
  DateTime toGregorian(HijriDate date) => date.toGregorian();

  @override
  int daysInMonth(int year, int month) =>
      HijriDate.getDaysInMonth(year, month);
}
