import 'package:flutter/material.dart';

/// 注册页面
class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          '注册',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              TextField(decoration: InputDecoration(hintText: '请输入用户名')),
              TextField(decoration: InputDecoration(hintText: '请输入密码')),
              TextField(decoration: InputDecoration(hintText: '请输入确认密码')),
              ElevatedButton(onPressed: () {}, child: Text('注册')),
            ],
          ),
        ),
      ),
    );
  }
}
