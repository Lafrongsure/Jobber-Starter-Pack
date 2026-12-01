import 'package:flutter/material.dart';

import '../../../core/storage/app_storage.dart';
import '../../profile/domain/user_profile.dart';
import '../domain/checklist_data.dart';
import '../domain/checklist_item.dart';
import 'deadline_banner.dart';

class ChecklistPage extends StatelessWidget {
  /// เปิดแท็บโปรไฟล์ (ส่งมาจาก MainNavigation)
  final VoidCallback? onOpenProfile;

  const ChecklistPage({
    super.key,
    this.onOpenProfile,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<UserProfile?>(
      valueListenable: AppStorage.profile,
      builder: (context, profile, _) {
        return ValueListenableBuilder<Set<String>>(
          valueListenable: AppStorage.completedTasks,
          builder: (context, done, _) {
            return _buildPage(context, profile, done);
          },
        );
      },
    );
  }

  Widget _buildPage(
    BuildContext context,
    UserProfile? profile,
    Set<String> done,
  ) {
    final items = itemsFor(checklistItems, profile);
    final doneCount = items.where((item) => done.contains(item.id)).length;
    final progress = items.isEmpty ? 0.0 : doneCount / items.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('เช็กลิสต์'),
        centerTitle: true,
        actions: [
          if (done.isNotEmpty)
            IconButton(
              tooltip: 'เริ่มใหม่',
              icon: const Icon(Icons.restart_alt),
              onPressed: () => _confirmReset(context),
            ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            profile == null || profile.name.isEmpty
                ? 'จบแล้วต้องทำอะไรบ้าง? ✅'
                : 'สู้ ๆ นะ ${profile.name}! ✅',
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          _ProgressCard(
            progress: progress,
            done: doneCount,
            total: items.length,
          ),
          const SizedBox(height: 12),
          const DeadlineBanner(),
          if (profile == null) ...[
            const SizedBox(height: 12),
            Card(
              color: Colors.amber.withValues(alpha: 0.15),
              child: ListTile(
                leading: const Icon(Icons.tune),
                title: const Text('ตั้งค่าโปรไฟล์ก่อน'),
                subtitle: const Text(
                  'ตอนนี้แสดงทุกข้อ ตั้งค่าโปรไฟล์แล้วจะเหลือเฉพาะเรื่องที่เกี่ยวกับคุณ',
                ),
                trailing: const Icon(Icons.chevron_right),
                onTap: onOpenProfile,
              ),
            ),
          ],
          for (final phase in ChecklistPhase.values)
            ..._buildPhase(context, phase, items, done),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  List<Widget> _buildPhase(
    BuildContext context,
    ChecklistPhase phase,
    List<ChecklistItem> items,
    Set<String> done,
  ) {
    final phaseItems =
        items.where((item) => item.phase == phase).toList();

    if (phaseItems.isEmpty) return const [];

    final phaseDone =
        phaseItems.where((item) => done.contains(item.id)).length;

    return [
      Padding(
        padding: const EdgeInsets.only(top: 24, bottom: 8),
        child: Row(
          children: [
            Expanded(
              child: Text(
                '${phase.emoji} ${phase.label}',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Text(
              '$phaseDone/${phaseItems.length}',
              style: TextStyle(color: Colors.grey.shade600),
            ),
          ],
        ),
      ),
      for (final item in phaseItems)
        _ChecklistTile(
          item: item,
          isDone: done.contains(item.id),
        ),
    ];
  }

  Future<void> _confirmReset(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('เริ่มเช็กลิสต์ใหม่?'),
        content: const Text('ข้อที่ติ๊กไว้ทั้งหมดจะถูกล้าง'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('ยกเลิก'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('เริ่มใหม่'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await AppStorage.resetChecklist();
    }
  }
}

class _ProgressCard extends StatelessWidget {
  final double progress;
  final int done;
  final int total;

  const _ProgressCard({
    required this.progress,
    required this.done,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.indigo.withValues(alpha: 0.08),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              checklistLevel(progress),
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 10,
              ),
            ),
            const SizedBox(height: 8),
            Text('ทำแล้ว $done จาก $total ข้อ'),
          ],
        ),
      ),
    );
  }
}

class _ChecklistTile extends StatelessWidget {
  final ChecklistItem item;
  final bool isDone;

  const _ChecklistTile({
    required this.item,
    required this.isDone,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: Theme(
        // ซ่อนเส้นขอบของ ExpansionTile
        data: Theme.of(context).copyWith(
          dividerColor: Colors.transparent,
        ),
        child: ExpansionTile(
          leading: Checkbox(
            value: isDone,
            onChanged: (value) {
              AppStorage.setTaskDone(item.id, value ?? false);
            },
          ),
          title: Text(
            item.title,
            style: TextStyle(
              decoration: isDone ? TextDecoration.lineThrough : null,
              color: isDone ? Colors.grey : null,
            ),
          ),
          childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
          expandedCrossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              item.detail,
              style: const TextStyle(height: 1.5),
            ),
            if (item.route != null) ...[
              const SizedBox(height: 8),
              OutlinedButton.icon(
                onPressed: () {
                  Navigator.pushNamed(context, item.route!);
                },
                icon: const Icon(Icons.open_in_new, size: 18),
                label: Text(item.routeLabel ?? 'เปิด'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
