import 'package:intl/intl.dart';

/// 时间转换工具类
class TimeConversionUtils {
  /// 将时间字符串转换为毫秒
  /// [timeString] 时间字符串，例如 "2026-04-09 14:30:45"
  /// [format] 时间格式，例如 "yyyy-MM-dd HH:mm:ss"
  static int timeStringToMilliseconds(String timeString, String format) {
    final dateFormat = DateFormat(format);
    final dateTime = dateFormat.parse(timeString);
    return dateTime.millisecondsSinceEpoch;
  }

  /// 将毫秒转换为时间字符串
  /// [milliseconds] 时间戳，例如 1749323445000
  /// [format] 时间格式，例如 "yyyy-MM-dd HH:mm:ss"
  static String millisecondsToTimeString(int milliseconds, String format) {
    final dateTime = DateTime.fromMillisecondsSinceEpoch(milliseconds);
    final dateFormat = DateFormat(format);
    return dateFormat.format(dateTime);
  }
}