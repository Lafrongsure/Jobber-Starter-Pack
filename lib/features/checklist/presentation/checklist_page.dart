import 'package:flutter/material.dart';
import '../../../core/i18n/app_language.dart';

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
        title: Text(context.tr('เช็กลิสต์', 'Checklist')),
        centerTitle: true,
        actions: [
          IconButton(
            tooltip: context.tr('เพิ่มวันสำคัญลงปฏิทิน', 'Add deadlines to calendar'),
            icon: const Icon(Icons.edit_calendar_outlined),
            onPressed: () => Navigator.pushNamed(context, '/calendar'),
          ),
          if (done.isNotEmpty)
            IconButton(
              tooltip: context.tr('เริ่มใหม่', 'Start over'),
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
                ? context.tr('จบแล้วต้องทำอะไรบ้าง? ✅', 'What to do after graduating ✅')
                : context.tr('สู้ ๆ นะ ${profile.name}! ✅', 'You got this, ${profile.name}! ✅'),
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
              color: Color.alphaBlend(Colors.amber.withValues(alpha: 0.15), Theme.of(context).colorScheme.surface),
              child: ListTile(
                leading: const Icon(Icons.tune),
                title: Text(context.tr('ตั้งค่าโปรไฟล์ก่อน', 'Set up your profile first')),
                subtitle: Text(
                  context.tr(
                    'ตอนนี้แสดงทุกข้อ ตั้งค่าโปรไฟล์แล้วจะเหลือเฉพาะเรื่องที่เกี่ยวกับคุณ',
                    'Showing everything. Set up your profile to see only what applies to you.',
                  ),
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
                '${phase.emoji} ${context.tr(phase.label, phase.labelEn)}',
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
        title: Text(context.tr('เริ่มเช็กลิสต์ใหม่?', 'Start the checklist over?')),
        content: Text(context.tr('ข้อที่ติ๊กไว้ทั้งหมดจะถูกล้าง', 'All ticked items will be cleared.')),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(context.tr('ยกเลิก', 'Cancel')),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(context.tr('เริ่มใหม่', 'Start over')),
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
      color: Color.alphaBlend(Colors.indigo.withValues(alpha: 0.08), Theme.of(context).colorScheme.surface),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              checklistLevel(progress, english: context.isEnglish),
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
            Text(context.tr('ทำแล้ว $done จาก $total ข้อ', 'Done $done of $total')),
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
            context.tr(item.title, item.titleEn),
            style: TextStyle(
              decoration: isDone ? TextDecoration.lineThrough : null,
              color: isDone ? Colors.grey : null,
            ),
          ),
          childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
          expandedCrossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.tr(item.detail, item.detailEn),
              style: const TextStyle(height: 1.5),
            ),
            if (item.route != null) ...[
              const SizedBox(height: 8),
              OutlinedButton.icon(
                onPressed: () {
                  Navigator.pushNamed(context, item.route!);
                },
                icon: const Icon(Icons.open_in_new, size: 18),
                label: Text(
                  context.tr(
                    item.routeLabel ?? 'เปิด',
                    item.routeLabelEn ?? 'Open',
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
