import 'package:flutter/material.dart';

/// BarTitleText 小控件
class BarTitleText extends StatelessWidget {
  final String text;
  final TextStyle? textStyle;

  const BarTitleText(this.text,
      {super.key,
      this.textStyle = const TextStyle(
        color: Colors.white,
        fontSize: 16,
        fontStyle: FontStyle.normal,
        fontWeight: FontWeight.bold,
      )});

  @override
  Widget build(BuildContext context) {
    return Text(text, style: textStyle);
  }
}
