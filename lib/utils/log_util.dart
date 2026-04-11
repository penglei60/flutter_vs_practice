import 'dart:developer' as developer;
import 'package:flutter/foundation.dart';
import 'package:logger/logger.dart';

// 自定义Logcat打印器：同时输出到Flutter Console和Android Logcat
class LogcatPrinter extends LogPrinter {
  final PrettyPrinter _prettyPrinter;

  LogcatPrinter({
    int methodCount = 0,
    int errorMethodCount = 0,
    int lineLength = 120,
    bool colors = false,
    bool printEmojis = true,
  }) : _prettyPrinter = PrettyPrinter(
         methodCount: methodCount,
         errorMethodCount: errorMethodCount,
         lineLength: lineLength,
         colors: colors,
         printEmojis: printEmojis,
       );

  @override
  List<String> log(LogEvent event) {
    // 先通过PrettyPrinter生成格式化的日志
    final lines = _prettyPrinter.log(event);

    // 将日志输出到Android Logcat
    for (var line in lines) {
      // 根据logger级别映射到Logcat级别
      final level = _getLogcatLevel(event.level);
      // 输出到Logcat，标签可自定义（这里用"FlutterLog"，便于筛选）
      developer.log(
        line,
        name: "FlutterLog", // Logcat的标签，可自定义
        level: level,
      );
    }

    return lines; // 保持原有Flutter Console输出
  }

  // 映射logger级别到Logcat级别（1=Trace, 2=Debug, 3=Info, 4=Warning, 5=Error）
  int _getLogcatLevel(Level level) {
    switch (level) {
      case Level.trace:
        return 1;
      case Level.debug:
        return 2;
      case Level.info:
        return 3;
      case Level.warning:
        return 4;
      case Level.error:
        return 5;
      case Level.fatal:
        return 5;
      default:
        return 2;
    }
  }
}

// 原有代码：替换_printer为自定义的LogcatPrinter
var _logger = Logger(
  printer: LogcatPrinter(
    // 核心替换：用自定义打印器
    methodCount: 0,
    errorMethodCount: 0,
    lineLength: 120,
    colors: false,
    printEmojis: true,
  ),
);

// 原有分级日志方法
// ignore: non_constant_identifier_names
LogT(String tag, String msg) {
  if (kDebugMode) {
    _logger.t("$tag==>$msg");
  }
}

// ignore: non_constant_identifier_names
LogD(String tag, String msg) {
  if (kDebugMode) {
    _logger.d("$tag==>$msg");
  }
}

// ignore: non_constant_identifier_names
LogI(String tag, String msg) {
  if (kDebugMode) {
    _logger.i("$tag==>$msg");
  }
}

// ignore: non_constant_identifier_names
LogW(String tag, String msg) {
  if (kDebugMode) {
    _logger.w("$tag==>$msg");
  }
}

// ignore: non_constant_identifier_names
LogE(String tag, String msg) {
  if (kDebugMode) {
    _logger.e("$tag==>$msg");
  }
}

// 优化长日志：指定Logcat标签，便于筛选
// ignore: non_constant_identifier_names
Loglong(String tag, String msg) {
  if (kDebugMode) {
    developer.log(
      "$tag==>$msg",
      name: "FlutterLog", // 和上面统一标签，方便筛选
      level: 2, // Debug级别
    );
  }
}
