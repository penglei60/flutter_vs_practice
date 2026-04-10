import 'package:flutter/material.dart';
import 'package:flutter_vs_practice/utils/date_time_utils.dart';

/// 登录页面
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('登录')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('登录'),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // Navigator.pushNamed(context, '/home');
                print(DateTimeUtils.getCurrentDateTime());
                print(DateTimeUtils.getCurrentDateTime1());
                print(DateTimeUtils.getCurrentDate());
                print(DateTimeUtils.getCurrentTime());
                print(
                  DateTimeUtils.formatDateTime(DateTime.now(), 'MMM dd, yyyy'),
                );
              },
              child: const Text('登录'),
            ),
          ],
        ),
      ),
    );
  }
}
