import 'package:flutter/material.dart';

/// AlertDialog 弹框
class AlertDialog extends StatefulWidget {
  final Text title;
  final Text content;

  const AlertDialog({super.key, required this.title, required this.content});

  @override
  State<StatefulWidget> createState() => _AlertDialogState();
}

class _AlertDialogState extends State<AlertDialog> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('AlertDialog')),
      body: Center(
        child: ElevatedButton(
          child: const Text('showDialog'),
          onPressed: () {
            showDialog(
              context: context,
              builder: (BuildContext context) {
                return const AlertDialog(title: Text('提示'), content: Text('提示的内容'),);
              },
            );
          },
        ),
      ),
    );
  }
}
