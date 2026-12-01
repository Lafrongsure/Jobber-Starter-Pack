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
            'เพิ่มไอคอนลงหน้าจอโฮม เปิดได้ทันทีแบบเต็มจอเหมือนแอปทั่วไป '
            'ไม่ต้องลงจาก App Store / Play Store',
            style: TextStyle(color: Colors.grey.shade600, height: 1.5),
          ),
          const SizedBox(height: 16),
          const _Platform(
            title: '🍎 iPhone / iPad (Safari)',
            steps: [
              'เปิดลิงก์แอปใน Safari (ต้องเป็น Safari)',
              'กดปุ่มแชร์ (สี่เหลี่ยมมีลูกศรชี้ขึ้น) ด้านล่างจอ',
              'เลื่อนหา "เพิ่มไปยังหน้าจอโฮม" (Add to Home Screen)',
              'กด "เพิ่ม" มุมขวาบน',
            ],
          ),
          const _Platform(
            title: '🤖 Android (Chrome)',
            steps: [
              'เปิดลิงก์แอปใน Chrome',
              'กดเมนู ⋮ มุมขวาบน',
              'เลือก "ติดตั้งแอป" หรือ "เพิ่มลงในหน้าจอหลัก"',
              'กด "ติดตั้ง"',
            ],
          ),
          const _Platform(
            title: '💻 คอมพิวเตอร์ (Chrome / Edge)',
            steps: [
              'เปิดลิงก์แอป',
              'กดไอคอนติดตั้ง (จอมีลูกศร) ทางขวาของช่องที่อยู่เว็บ',
              'กด "ติดตั้ง"',
            ],
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.indigo.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Text(
              '💡 ข้อมูลที่กรอก (โปรไฟล์ เช็กลิสต์ เรซูเม่) เก็บแยกตามเบราว์เซอร์ '
              'ถ้าเคยใช้ในเบราว์เซอร์อื่นมาก่อน ใช้เมนู "สำรอง / ย้ายข้อมูล" '
              'ในหน้าโปรไฟล์ เพื่อย้ายข้อมูลมาได้',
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
