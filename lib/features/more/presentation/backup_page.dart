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
    _toast(context.tr('คัดลอกข้อมูลสำรองแล้ว ✅ เก็บไว้ในโน้ตหรือส่งให้ตัวเองในแชต', 'Backup copied ✅ Keep it in a note or send it to yourself in a chat'));
  }

  Future<void> _import() async {
    final text = importController.text.trim();
    if (text.isEmpty) {
      _toast(context.tr('วางข้อมูลสำรองลงในช่องก่อน', 'Paste your backup into the box first'));
      return;
    }

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(context.tr('นำข้อมูลสำรองกลับมา?', 'Restore this backup?')),
        content: Text(
          context.tr('ข้อมูลในเครื่องนี้ (โปรไฟล์ เช็กลิสต์ เรซูเม่ ค่าที่กรอกไว้) '
          'จะถูกแทนที่ด้วยข้อมูลสำรอง', 'The data on this device (profile, checklist, resume, saved inputs) will be replaced by the backup'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(context.tr('ยกเลิก', 'Cancel')),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(context.tr('นำกลับมา', 'Restore')),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    try {
      await AppStorage.importBackup(text);
      importController.clear();
      if (!mounted) return;
      _toast(context.tr('นำข้อมูลกลับมาแล้ว', 'Backup restored'));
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
            context.tr('ข้อมูลเก็บในเครื่อง/เบราว์เซอร์นี้เท่านั้น ถ้าล้างประวัติเว็บหรือเปลี่ยนเครื่อง '
            'ข้อมูลจะหาย สำรองเก็บไว้ก่อนได้ แล้วนำไปวางในเครื่องใหม่', 'Your data lives only on this device/browser. Clearing browsing data or switching devices loses it. Make a backup, then paste it on the new device.'),
            style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant, height: 1.5),
          ),
          const SizedBox(height: 24),
          Text(
            context.tr('1. สำรองข้อมูล', '1. Back up'),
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
          Text(
            context.tr('2. นำข้อมูลกลับมา (ในเครื่องใหม่)', '2. Restore (on the new device)'),
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: importController,
            minLines: 4,
            maxLines: 8,
            decoration: InputDecoration(
              hintText: context.tr('วางข้อมูลสำรองที่คัดลอกไว้ตรงนี้', 'Paste your copied backup here'),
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
