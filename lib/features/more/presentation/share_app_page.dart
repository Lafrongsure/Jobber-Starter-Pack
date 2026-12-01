import 'package:flutter/material.dart';
import '../../../core/i18n/app_language.dart';
import 'package:flutter/services.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../../core/config/app_info.dart';

class ShareAppPage extends StatelessWidget {
  const ShareAppPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.tr('แชร์ให้เพื่อน', 'Share with friends')),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const Text(
            'ให้เพื่อนสแกน QR หรือส่งลิงก์ไปได้เลย 🎓',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 24),
          Center(
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                // QR ต้องพื้นขาวเสมอ แม้อยู่ในโหมดมืด จะได้สแกนติด
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: QrImageView(
                data: AppInfo.webUrl,
                size: 220,
                backgroundColor: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 24),
          SelectableText(
            AppInfo.webUrl,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 13),
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: () async {
              await Clipboard.setData(
                const ClipboardData(text: AppInfo.webUrl),
              );
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('คัดลอกลิงก์แล้ว ✅')),
                );
              }
            },
            icon: const Icon(Icons.copy),
            label: Text(context.tr('คัดลอกลิงก์', 'Copy link')),
          ),
        ],
      ),
    );
  }
}
