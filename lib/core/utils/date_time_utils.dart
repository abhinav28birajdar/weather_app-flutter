import 'package:intl/intl.dart';

class DateTimeUtils {
  DateTimeUtils._();

  static String formatTime(DateTime dateTime, {bool use24Hour = true}) {
    final format = use24Hour ? 'HH:mm' : 'h:mm a';
    return DateFormat(format).format(dateTime);
  }

  static String formatDate(DateTime dateTime) {
    return DateFormat('EEE, MMM d').format(dateTime);
  }

  static String formatFullDate(DateTime dateTime) {
    return DateFormat('EEEE, MMMM d, yyyy').format(dateTime);
  }

  static String formatDayShort(DateTime dateTime) {
    final now = DateTime.now();
    if (dateTime.day == now.day &&
        dateTime.month == now.month &&
        dateTime.year == now.year) {
      return 'Today';
    }
    final tomorrow = now.add(const Duration(days: 1));
    if (dateTime.day == tomorrow.day &&
        dateTime.month == tomorrow.month &&
        dateTime.year == tomorrow.year) {
      return 'Tomorrow';
    }
    return DateFormat('EEE').format(dateTime);
  }

  static String timeAgo(DateTime dateTime) {
    final diff = DateTime.now().difference(dateTime);
    if (diff.inSeconds < 60) return 'Just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    if (diff.inDays < 7) return '${diff.inDays}d ago';
    return DateFormat('MMM d').format(dateTime);
  }

  static bool isNightTime(DateTime time, DateTime sunrise, DateTime sunset) {
    return time.isBefore(sunrise) || time.isAfter(sunset);
  }

  static String formatHour(DateTime dateTime, {bool use24Hour = true}) {
    final format = use24Hour ? 'HH:00' : 'h a';
    return DateFormat(format).format(dateTime);
  }
}
