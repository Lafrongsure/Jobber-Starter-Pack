import 'package:flutter/material.dart';
import '../../../core/i18n/app_language.dart';

class InstallGuidePage extends StatelessWidget {
  const InstallGuidePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.tr('ติดตั้งเป็นแอป', 'Install as an app')),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            context.tr('เพิ่มไอคอนลงหน้าจอโฮม เปิดได้ทันทีแบบเต็มจอเหมือนแอปทั่วไป '
            'ไม่ต้องลงจาก App Store / Play Store', 'Add an icon to your home screen and open it full-screen like any app. No App Store / Play Store needed.'),
            style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant, height: 1.5),
          ),
          const SizedBox(height: 16),
          _Platform(
            title: 'iPhone / iPad (Safari)',
            steps: [
              context.tr('เปิดลิงก์แอปใน Safari (ต้องเป็น Safari)', 'Open the app link in Safari (it must be Safari)'),
              context.tr('กดปุ่มแชร์ (สี่เหลี่ยมมีลูกศรชี้ขึ้น) ด้านล่างจอ', 'Tap the Share button (square with an up arrow) at the bottom'),
              context.tr('เลื่อนหา "เพิ่มไปยังหน้าจอโฮม" (Add to Home Screen)', 'Scroll to "Add to Home Screen"'),
              context.tr('กด "เพิ่ม" มุมขวาบน', 'Tap "Add" in the top right'),
            ],
          ),
          _Platform(
            title: 'Android (Chrome)',
            steps: [
              context.tr('เปิดลิงก์แอปใน Chrome', 'Open the app link in Chrome'),
              context.tr('กดเมนู ⋮ มุมขวาบน', 'Tap the ⋮ menu in the top right'),
              context.tr('เลือก "ติดตั้งแอป" หรือ "เพิ่มลงในหน้าจอหลัก"', 'Choose "Install app" or "Add to Home screen"'),
              context.tr('กด "ติดตั้ง"', 'Tap "Install"'),
            ],
          ),
          _Platform(
            title: context.tr('คอมพิวเตอร์ (Chrome / Edge)', 'Computer (Chrome / Edge)'),
            steps: [
              context.tr('เปิดลิงก์แอป', 'Open the app link'),
              context.tr('กดไอคอนติดตั้ง (จอมีลูกศร) ทางขวาของช่องที่อยู่เว็บ', 'Click the install icon (screen with an arrow) at the right of the address bar'),
              context.tr('กด "ติดตั้ง"', 'Tap "Install"'),
            ],
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Text(
              context.tr('ข้อมูลที่กรอก (โปรไฟล์ เช็กลิสต์ เรซูเม่) เก็บแยกตามเบราว์เซอร์ '
              'ถ้าเคยใช้ในเบราว์เซอร์อื่นมาก่อน ใช้เมนู "สำรอง / ย้ายข้อมูล" '
              'ในหน้าโปรไฟล์ เพื่อย้ายข้อมูลมาได้', 'Your data (profile, checklist, resume) is stored per browser. If you used another browser before, move it with "Backup & restore" in Profile.'),
              style: TextStyle(height: 1.5),
            ),
          ),
        ],
      ),
    );
  }
}

class _Platform extends StatelessWidget {
  final String title;
  final List<String> steps;

  const _Platform({required this.title, required this.steps});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            for (var i = 0; i < steps.length; i++)
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Text('${i + 1}. ${steps[i]}'),
              ),
          ],
        ),
      ),
    );
  }
}
