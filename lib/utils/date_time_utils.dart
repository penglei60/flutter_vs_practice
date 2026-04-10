import 'package:intl/intl.dart';

/// 时间工具类
class DateTimeUtils {
  DateTimeUtils._();

  /// 获取当前时间的完整格式：yyyy-MM-dd HH:mm:ss
  static String getCurrentDateTime() {
    final now = DateTime.now();
    return DateFormat('yyyy-MM-dd HH:mm:ss').format(now);
  }

  /// 获取当前时间的格式：yyyy-MM-dd HH:mm
  static String getCurrentDateTime1() {
    final now = DateTime.now();
    return DateFormat('yyyy-MM-dd HH:mm').format(now);
  }

  /// 获取当前日期：yyyy-MM-dd
  static String getCurrentDate() {
    final now = DateTime.now();
    return DateFormat('yyyy-MM-dd').format(now);
  }

  /// 获取当前时间：HH:mm
  static String getCurrentTime() {
    final now = DateTime.now();
    return DateFormat('HH:mm').format(now);
  }

  /// 自定义格式化日期时间
  static String formatDateTime(DateTime dateTime, String format) {
    return DateFormat(format).format(dateTime);
  }
}