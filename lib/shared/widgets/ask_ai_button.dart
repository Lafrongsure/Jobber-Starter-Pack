import 'package:flutter/material.dart';

/// ปุ่ม "ถาม AI" บน AppBar เปิดแชตพร้อมคำถามแนะนำของหัวข้อนั้น
class AskAiButton extends StatelessWidget {
  final String topic;

  const AskAiButton({
    super.key,
    required this.topic,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: 'ถาม Jobber AI',
      icon: const Icon(Icons.smart_toy_outlined),
      onPressed: () {
        Navigator.pushNamed(
          context,
          '/ai',
          arguments: {'topic': topic},
        );
      },
    );
  }
}
