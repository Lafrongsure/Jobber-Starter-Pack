import 'package:flutter/material.dart';
import '../../../core/i18n/app_language.dart';
import 'package:flutter/services.dart';

import '../../../core/storage/app_storage.dart';

class BackupPage extends StatefulWidget {
  const BackupPage({super.key});

  @override
  State<BackupPage> createState() => _BackupPageState();
}

class _BackupPageState extends State<BackupPage> {
  final importController = TextEditingController();
  String? exported;

  @override
  void dispose() {
    importController.dispose();
    super.dispose();
  }

  void _toast(String text) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(text)),
    );
  }

  Future<void> _export() async {
    final code = AppStorage.exportBackup();
    await Clipboard.setData(ClipboardData(text: code));

    if (!mounted) return;
    setState(() => exported = code);
    _toast('คัดลอกข้อมูลสำรองแล้ว ✅ เก็บไว้ในโน้ตหรือส่งให้ตัวเองในแชต');
  }

  Future<void> _import() async {
    final text = importController.text.trim();
    if (text.isEmpty) {
      _toast('วางข้อมูลสำรองลงในช่องก่อนค่ะ');
      return;
    }

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('นำข้อมูลสำรองกลับมา?'),
        content: const Text(
          'ข้อมูลในเครื่องนี้ (โปรไฟล์ เช็กลิสต์ เรซูเม่ ค่าที่กรอกไว้) '
          'จะถูกแทนที่ด้วยข้อมูลสำรอง',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('ยกเลิก'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('นำกลับมา'),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    try {
      await AppStorage.importBackup(text);
      importController.clear();
      _toast('นำข้อมูลกลับมาแล้ว ✅');
    } on FormatException catch (error) {
      _toast(error.message);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.tr('สำรอง / ย้ายข้อมูล', 'Backup & restore')),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'ข้อมูลเก็บในเครื่อง/เบราว์เซอร์นี้เท่านั้น ถ้าล้างประวัติเว็บหรือเปลี่ยนเครื่อง '
            'ข้อมูลจะหาย สำรองเก็บไว้ก่อนได้ แล้วนำไปวางในเครื่องใหม่',
            style: TextStyle(color: Colors.grey.shade600, height: 1.5),
          ),
          const SizedBox(height: 24),
          const Text(
            '1. สำรองข้อมูล',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          FilledButton.icon(
            onPressed: _export,
            icon: const Icon(Icons.backup_outlined),
            label: Text(context.tr('คัดลอกข้อมูลสำรอง', 'Copy backup')),
          ),
          if (exported != null) ...[
            const SizedBox(height: 8),
            Container(
              height: 120,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                border: Border.all(color: Theme.of(context).dividerColor),
                borderRadius: BorderRadius.circular(12),
              ),
              child: SingleChildScrollView(
                child: SelectableText(
                  exported!,
                  style: const TextStyle(fontSize: 11),
                ),
              ),
            ),
          ],
          const SizedBox(height: 32),
          const Text(
            '2. นำข้อมูลกลับมา (ในเครื่องใหม่)',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: importController,
            minLines: 4,
            maxLines: 8,
            decoration: const InputDecoration(
              hintText: 'วางข้อมูลสำรองที่คัดลอกไว้ตรงนี้',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: _import,
            icon: const Icon(Icons.restore),
            label: Text(context.tr('นำข้อมูลกลับมา', 'Restore data')),
          ),
        ],
      ),
    );
  }
}
