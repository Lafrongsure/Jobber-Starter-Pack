import 'package:flutter/material.dart';

import '../../../core/i18n/app_language.dart';
import '../../../core/storage/app_storage.dart';
import '../domain/checklist_item.dart';

/// เปิดหน้ารายละเอียดของข้อในเช็กลิสต์
Future<void> openChecklistItem(BuildContext context, ChecklistItem item) {
  return Navigator.of(context).push(
    MaterialPageRoute<void>(
      settings: RouteSettings(name: '/checklist/${item.id}'),
      builder: (_) => ChecklistItemPage(item: item),
    ),
  );
}

/// หน้ารายละเอียด 1 ข้อ: ทำยังไง ไปเครื่องมือที่เกี่ยวข้อง และติ๊กว่าทำแล้ว
class ChecklistItemPage extends StatelessWidget {
  final ChecklistItem item;

  const ChecklistItemPage({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(context.tr(item.phase.label, item.phase.labelEn)),
        centerTitle: true,
      ),
      body: ValueListenableBuilder<Set<String>>(
        valueListenable: AppStorage.completedTasks,
        builder: (context, done, _) {
          final isDone = done.contains(item.id);

          return ListView(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
            children: [
              Text(
                context.tr(item.title, item.titleEn),
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, height: 1.35),
              ),
              if (isDone) ...[
                const SizedBox(height: 8),
                Row(
                  children: [
                    Icon(Icons.check_circle, size: 18, color: scheme.primary),
                    const SizedBox(width: 6),
                    Text(
                      context.tr('ทำแล้ว', 'Done'),
                      style: TextStyle(color: scheme.primary, fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ],
              const SizedBox(height: 16),
              Text(
                context.tr(item.detail, item.detailEn),
                style: const TextStyle(fontSize: 16, height: 1.6),
              ),
              const SizedBox(height: 28),
              if (item.route != null) ...[
                FilledButton.icon(
                  onPressed: () => Navigator.pushNamed(context, item.route!),
                  icon: const Icon(Icons.arrow_forward),
                  label: Text(context.tr(
                    item.routeLabel ?? 'ไปที่เครื่องมือ',
                    item.routeLabelEn ?? 'Open the tool',
                  )),
                ),
                const SizedBox(height: 12),
              ],
              if (isDone)
                OutlinedButton.icon(
                  onPressed: () => AppStorage.setTaskDone(item.id, false),
                  icon: const Icon(Icons.undo),
                  label: Text(context.tr('ยังไม่ได้ทำ', 'Mark as not done')),
                )
              else
                FilledButton.tonalIcon(
                  onPressed: () async {
                    await AppStorage.setTaskDone(item.id, true);
                    if (context.mounted) Navigator.of(context).pop();
                  },
                  icon: const Icon(Icons.check),
                  label: Text(context.tr('ทำเสร็จแล้ว', 'Mark as done')),
                ),
            ],
          );
        },
      ),
    );
  }
}
