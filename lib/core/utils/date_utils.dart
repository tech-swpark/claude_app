import 'package:intl/intl.dart';

///     
/// 
///     /   .
/// -  
/// -  
/// -   
/// -  
class DateUtils {
  DateUtils._();

  //  
  static final DateFormat _dateFormat = DateFormat('yyyy-MM-dd');
  static final DateFormat _timeFormat = DateFormat('HH:mm');
  static final DateFormat _dateTimeFormat = DateFormat('yyyy-MM-dd HH:mm');
  static final DateFormat _displayDateFormat = DateFormat('M d');
  static final DateFormat _displayDateTimeFormat = DateFormat('M d HH:mm');
  static final DateFormat _weekdayFormat = DateFormat('EEEE', 'ko');
  static final DateFormat _shortWeekdayFormat = DateFormat('E', 'ko');
  static final DateFormat _monthDayFormat = DateFormat('MM/dd');
  static final DateFormat _hourMinuteFormat = DateFormat('a h:mm', 'ko');

  ///   
  static DateTime get now => DateTime.now();

  ///   ( 0 )
  static DateTime get today {
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day);
  }

  ///  
  static DateTime get yesterday => today.subtract(const Duration(days: 1));

  ///  
  static DateTime get tomorrow => today.add(const Duration(days: 1));

  ///    ()
  static DateTime get startOfWeek {
    final now = DateTime.now();
    final diff = now.weekday - 1;
    return now.subtract(Duration(days: diff));
  }

  ///    ()
  static DateTime get endOfWeek => startOfWeek.add(const Duration(days: 6));

  ///    (yyyy-MM-dd)
  static String formatDate(DateTime date) => _dateFormat.format(date);

  ///    (HH:mm)
  static String formatTime(DateTime date) => _timeFormat.format(date);

  ///     (yyyy-MM-dd HH:mm)
  static String formatDateTime(DateTime date) => _dateTimeFormat.format(date);

  ///     (M d)
  static String formatDisplayDate(DateTime date) => _displayDateFormat.format(date);

  ///     (M d HH:mm)
  static String formatDisplayDateTime(DateTime date) => _displayDateTimeFormat.format(date);

  ///   (, ...)
  static String formatWeekday(DateTime date) => _weekdayFormat.format(date);

  ///    (, ...)
  static String formatShortWeekday(DateTime date) => _shortWeekdayFormat.format(date);

  /// /  (MM/dd)
  static String formatMonthDay(DateTime date) => _monthDayFormat.format(date);

  /// 12    ( 10:30)
  static String formatHourMinute(DateTime date) => _hourMinuteFormat.format(date);

  ///    ( , 5 , 2  )
  static String formatRelativeTime(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inDays > 7) {
      return formatDisplayDate(date);
    } else if (difference.inDays > 0) {
      return '${difference.inDays} ';
    } else if (difference.inHours > 0) {
      return '${difference.inHours} ';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes} ';
    } else if (difference.inSeconds > 30) {
      return '${difference.inSeconds} ';
    } else {
      return ' ';
    }
  }

  ///    (, ,  )
  static String formatSmartDate(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final dateOnly = DateTime(date.year, date.month, date.day);

    if (dateOnly == today) {
      return '';
    } else if (dateOnly == today.subtract(const Duration(days: 1))) {
      return '';
    } else if (dateOnly == today.add(const Duration(days: 1))) {
      return '';
    } else {
      return formatDisplayDate(date);
    }
  }

  ///    ( 14:30,  09:15,  M d)
  static String formatSmartDateTime(DateTime date) {
    final smartDate = formatSmartDate(date);
    if (smartDate == '' || smartDate == '' || smartDate == '') {
      return '$smartDate ${formatTime(date)}';
    } else {
      return smartDate;
    }
  }

  ///    
  static String formatWeatherUpdateTime(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inMinutes < 1) {
      return ' ';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes}  ';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}  ';
    } else {
      return '${formatDisplayDate(date)} ';
    }
  }

  ///    ( )
  static int daysBetween(DateTime from, DateTime to) {
    final fromDate = DateTime(from.year, from.month, from.day);
    final toDate = DateTime(to.year, to.month, to.day);
    return toDate.difference(fromDate).inDays;
  }

  ///    ( )
  static int hoursBetween(DateTime from, DateTime to) {
    return to.difference(from).inHours;
  }

  ///   
  static int minutesBetween(DateTime from, DateTime to) {
    return to.difference(from).inMinutes;
  }

  ///     
  static bool isSameDay(DateTime date1, DateTime date2) {
    return date1.year == date2.year &&
           date1.month == date2.month &&
           date1.day == date2.day;
  }

  ///     
  static bool isSameWeek(DateTime date1, DateTime date2) {
    final startOfWeek1 = date1.subtract(Duration(days: date1.weekday - 1));
    final startOfWeek2 = date2.subtract(Duration(days: date2.weekday - 1));
    return isSameDay(startOfWeek1, startOfWeek2);
  }

  ///  
  static bool isToday(DateTime date) => isSameDay(date, now);

  ///  
  static bool isYesterday(DateTime date) => isSameDay(date, yesterday);

  ///  
  static bool isTomorrow(DateTime date) => isSameDay(date, tomorrow);

  ///   
  static bool isThisWeek(DateTime date) => isSameWeek(date, now);

  ///   
  static bool isPast(DateTime date) => date.isBefore(now);

  ///   
  static bool isFuture(DateTime date) => date.isAfter(now);

  ///     (, )
  static bool isWeekend(DateTime date) {
    return date.weekday == DateTime.saturday || date.weekday == DateTime.sunday;
  }

  ///    
  static bool isWeekday(DateTime date) => !isWeekend(date);

  ///   (00:00:00) 
  static DateTime startOfDay(DateTime date) {
    return DateTime(date.year, date.month, date.day);
  }

  ///   (23:59:59.999) 
  static DateTime endOfDay(DateTime date) {
    return DateTime(date.year, date.month, date.day, 23, 59, 59, 999);
  }

  ///    
  static DateTime startOfMonth(DateTime date) {
    return DateTime(date.year, date.month, 1);
  }

  ///   
  static DateTime endOfMonth(DateTime date) {
    final nextMonth = date.month == 12 
        ? DateTime(date.year + 1, 1, 1)
        : DateTime(date.year, date.month + 1, 1);
    return nextMonth.subtract(const Duration(days: 1));
  }

  ///    
  static DateTime startOfYear(DateTime date) {
    return DateTime(date.year, 1, 1);
  }

  ///   
  static DateTime endOfYear(DateTime date) {
    return DateTime(date.year, 12, 31);
  }

  ///    
  static DateTime setTime(DateTime date, int hour, [int minute = 0, int second = 0]) {
    return DateTime(date.year, date.month, date.day, hour, minute, second);
  }

  ///    
  static DateTime addDays(DateTime date, int days) {
    return date.add(Duration(days: days));
  }

  ///    
  static DateTime addHours(DateTime date, int hours) {
    return date.add(Duration(hours: hours));
  }

  ///    
  static DateTime addMinutes(DateTime date, int minutes) {
    return date.add(Duration(minutes: minutes));
  }

  ///    
  static DateTime addMonths(DateTime date, int months) {
    int year = date.year;
    int month = date.month + months;
    
    while (month > 12) {
      month -= 12;
      year++;
    }
    while (month < 1) {
      month += 12;
      year--;
    }
    
    return DateTime(year, month, date.day, date.hour, date.minute, date.second);
  }

  ///    
  static DateTime addYears(DateTime date, int years) {
    return DateTime(date.year + years, date.month, date.day, 
                   date.hour, date.minute, date.second);
  }

  ///  DateTime 
  static DateTime fromTimestamp(int timestamp) {
    return DateTime.fromMillisecondsSinceEpoch(timestamp);
  }

  /// DateTime  
  static int toTimestamp(DateTime date) {
    return date.millisecondsSinceEpoch;
  }

  /// ISO 8601  DateTime 
  static DateTime? fromIsoString(String? isoString) {
    if (isoString == null || isoString.isEmpty) return null;
    try {
      return DateTime.parse(isoString);
    } catch (e) {
      return null;
    }
  }

  /// DateTime ISO 8601  
  static String toIsoString(DateTime date) {
    return date.toIso8601String();
  }

  /// UTC DateTime   
  static DateTime toLocal(DateTime utcDate) {
    return utcDate.toLocal();
  }

  ///  DateTime UTC 
  static DateTime toUtc(DateTime localDate) {
    return localDate.toUtc();
  }

  ///    ( )
  static int getTimezoneOffset() {
    return DateTime.now().timeZoneOffset.inMinutes;
  }

  ///   
  static String getTimezoneName() {
    return DateTime.now().timeZoneName;
  }

  ///   
  static bool isValidDate(int year, int month, int day) {
    if (month < 1 || month > 12) return false;
    if (day < 1) return false;
    
    final daysInMonth = [31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31];
    
    //  
    if (month == 2 && isLeapYear(year)) {
      return day <= 29;
    }
    
    return day <= daysInMonth[month - 1];
  }

  ///  
  static bool isLeapYear(int year) {
    return (year % 4 == 0) && ((year % 100 != 0) || (year % 400 == 0));
  }

  ///    
  static int getDaysInMonth(int year, int month) {
    if (month == 2 && isLeapYear(year)) {
      return 29;
    }
    const daysInMonth = [31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31];
    return daysInMonth[month - 1];
  }

  ///   
  static List<DateTime> getDateRange(DateTime start, DateTime end) {
    final dates = <DateTime>[];
    var current = startOfDay(start);
    final endDate = startOfDay(end);
    
    while (current.isBefore(endDate) || isSameDay(current, endDate)) {
      dates.add(current);
      current = addDays(current, 1);
    }
    
    return dates;
  }

  ///     ( )
  static List<DateTime> getWeekDates(DateTime date) {
    final startOfWeek = date.subtract(Duration(days: date.weekday - 1));
    return List.generate(7, (index) => addDays(startOfWeek, index));
  }

  ///    
  static List<DateTime> getMonthDates(DateTime date) {
    final start = startOfMonth(date);
    final end = endOfMonth(date);
    return getDateRange(start, end);
  }

  ///      (6 × 7)
  static List<DateTime> getCalendarDates(DateTime date) {
    final firstDay = startOfMonth(date);
    final startDate = firstDay.subtract(Duration(days: firstDay.weekday - 1));
    return List.generate(42, (index) => addDays(startDate, index));
  }

  ///   ()
  static List<DateTime> sortDatesAscending(List<DateTime> dates) {
    final sortedDates = List<DateTime>.from(dates);
    sortedDates.sort((a, b) => a.compareTo(b));
    return sortedDates;
  }

  ///   ()
  static List<DateTime> sortDatesDescending(List<DateTime> dates) {
    final sortedDates = List<DateTime>.from(dates);
    sortedDates.sort((a, b) => b.compareTo(a));
    return sortedDates;
  }

  ///   
  static List<DateTime> removeDuplicateDates(List<DateTime> dates) {
    final uniqueDates = <DateTime>[];
    for (final date in dates) {
      final dateOnly = startOfDay(date);
      if (!uniqueDates.any((d) => isSameDay(d, dateOnly))) {
        uniqueDates.add(dateOnly);
      }
    }
    return uniqueDates;
  }

  ///   (  )
  static List<DateTime> filterDates(List<DateTime> dates, bool Function(DateTime) predicate) {
    return dates.where(predicate).toList();
  }

  ///  
  static List<DateTime> filterWeekdays(List<DateTime> dates) {
    return filterDates(dates, isWeekday);
  }

  ///  
  static List<DateTime> filterWeekends(List<DateTime> dates) {
    return filterDates(dates, isWeekend);
  }

  ///  N  
  static List<DateTime> getRecentDays(int days) {
    final today = startOfDay(DateTime.now());
    return List.generate(days, (index) => today.subtract(Duration(days: index)));
  }

  ///  N  
  static List<DateTime> getUpcomingDays(int days) {
    final today = startOfDay(DateTime.now());
    return List.generate(days, (index) => today.add(Duration(days: index)));
  }
}