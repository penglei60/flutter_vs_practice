import 'package:flutter/material.dart';
import 'package:toastification/toastification.dart';

/// Toast
class ToastUtil {
  static show({
    required BuildContext context,
    String msg = "This is Center Short Toast",
    int second = 2,
    ToastificationType type = ToastificationType.info,
    Color backgroundColor = Colors.black,
    Color textColor = Colors.white,
    double fontSize = 14.0,
  }) {
    toastification.show(
      context: context,
      title: Text(msg, style: TextStyle(color: textColor, fontSize: fontSize)),
      type: type,
      alignment: Alignment.center,
      backgroundColor: backgroundColor,
      autoCloseDuration: Duration(seconds: second),
      animationDuration: Duration(milliseconds: 500),
    );
  }

  static dismiss() {
    toastification.dismissAll();
  }
}
