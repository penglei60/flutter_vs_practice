import 'package:flutter/material.dart';
import 'package:flutter_vs_practice/utils/time_conversion_utils.dart';

/// 设置页面
class SetPage extends StatefulWidget {
  const SetPage({super.key});

  @override
  State<SetPage> createState() => _SetPageState();
}

class _SetPageState extends State<SetPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('设置')),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('设置'),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  String timeString = "2026-04-09 14:30:45";
                  int milliseconds =
                      TimeConversionUtils.timeStringToMilliseconds(
                        timeString,
                        "yyyy-MM-dd HH:mm:ss",
                      );
                  print(milliseconds);
                },
                child: const Text('时间字符串转毫秒'),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  String formattedTime =
                      TimeConversionUtils.millisecondsToTimeString(
                        1760123445000,
                        "yyyy-MM-dd HH:mm:ss",
                      );
                  print(formattedTime);
                },
                child: const Text('毫秒转时间字符串'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
