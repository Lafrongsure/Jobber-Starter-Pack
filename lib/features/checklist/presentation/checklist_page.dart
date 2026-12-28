import 'package:flutter/material.dart';
import '../../../core/i18n/app_language.dart';

import '../../../core/storage/app_storage.dart';
import '../../profile/domain/user_profile.dart';
import '../domain/checklist_data.dart';
import '../domain/checklist_item.dart';
import 'checklist_item_page.dart';
import 'deadline_banner.dart';

class ChecklistPage extends StatefulWidget {
  /// เปิดแท็บโปรไฟล์ / หน้าหลัก (ส่งมาจาก MainNavigation)
  final VoidCallback? onOpenProfile;
  final VoidCallback? onOpenHome;

  const ChecklistPage({
    super.key,
    this.onOpenProfile,
    this.onOpenHome,
  });

  @override
  State<ChecklistPage> createState() => _ChecklistPageState();
}

class _ChecklistPageState extends State<ChecklistPage> {
  /// ดูทุกข้อ แม้ไม่ตรงกับสถานะในโปรไฟล์
  bool _showAll = false;

  VoidCallback? get onOpenProfile => widget.onOpenProfile;
  VoidCallback? get onOpenHome => widget.onOpenHome;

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
    final mine = itemsFor(checklistItems, profile);
    final hiddenCount = checklistItems.length - mine.length;
    final items = _showAll ? checklistItems : mine;
    final allDone = items.isNotEmpty && items.every((item) => done.contains(item.id));
    final doneCount = items.where((item) => done.contains(item.id)).length;
    final progress = items.isEmpty ? 0.0 : doneCount / items.length;

    return Scaffold(
      appBar: AppBar(
        leading: onOpenHome == null
            ? null
            : IconButton(
                tooltip: context.tr('กลับหน้าหลัก', 'Back to Home'),
                icon: const Icon(Icons.arrow_back),
                onPressed: onOpenHome,
              ),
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
                ? context.tr('จบแล้วต้องทำอะไรบ้าง?', 'What to do after graduating')
                : context.tr('สู้ ๆ นะ ${profile.name}!', 'You got this, ${profile.name}!'),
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
              color: Theme.of(context).colorScheme.secondaryContainer,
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
          if (profile != null && hiddenCount > 0) ...[
            const SizedBox(height: 12),
            _FilterCard(
              showAll: _showAll,
              shown: mine.length,
              hidden: hiddenCount,
              status: context.tr(profile.status.label, profile.status.labelEn),
              onToggle: () => setState(() => _showAll = !_showAll),
              onOpenProfile: onOpenProfile,
            ),
          ],
          const SizedBox(height: 16),
          Text(
            context.tr(
              'รวมเรื่องที่คนจบใหม่มักไม่รู้ว่าต้องทำ ตั้งแต่เรียนจบ หางาน จนเริ่มทำงาน แตะแต่ละข้อเพื่อดูวิธีทำและไปที่เครื่องมือ ติ๊กช่องหน้าข้อเมื่อทำเสร็จ',
              'Things new grads often don’t know they need to do, from graduating and job hunting to starting work. Tap an item to see how and open its tool. Tick the box when done.',
            ),
            style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant),
          ),
          for (final phase in ChecklistPhase.values)
            ..._buildPhase(context, phase, items, done),
          const SizedBox(height: 24),
          _NextStepsCard(
            allDone: allDone,
            canShowMore: profile != null && hiddenCount > 0 && !_showAll,
            onShowAll: () => setState(() => _showAll = true),
            onOpenHome: onOpenHome,
          ),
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
                context.tr(phase.label, phase.labelEn),
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Text(
              '$phaseDone/${phaseItems.length}',
              style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant),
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
      color: Theme.of(context).colorScheme.primaryContainer,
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
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        contentPadding: const EdgeInsets.fromLTRB(4, 4, 12, 4),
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
            color: isDone ? Theme.of(context).colorScheme.onSurfaceVariant : null,
          ),
        ),
        subtitle: item.route == null || isDone
            ? null
            : Text(
                context.tr(item.routeLabel ?? 'มีเครื่องมือช่วย', item.routeLabelEn ?? 'Has a tool'),
                style: TextStyle(color: Theme.of(context).colorScheme.primary, fontSize: 13),
              ),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => openChecklistItem(context, item),
      ),
    );
  }
}

/// บอกว่ากำลังกรองตามสถานะ และให้กดดูทุกข้อได้
class _FilterCard extends StatelessWidget {
  final bool showAll;
  final int shown;
  final int hidden;
  final String status;
  final VoidCallback onToggle;
  final VoidCallback? onOpenProfile;

  const _FilterCard({
    required this.showAll,
    required this.shown,
    required this.hidden,
    required this.status,
    required this.onToggle,
    this.onOpenProfile,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Card(
      color: scheme.secondaryContainer,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 6),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.filter_alt_outlined, size: 20, color: scheme.primary),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    showAll
                        ? context.tr(
                            'กำลังแสดงทุกข้อ รวมเรื่องที่อาจยังไม่เกี่ยวกับคุณตอนนี้',
                            'Showing everything, including items that may not apply to you yet.',
                          )
                        : context.tr(
                            'แสดงเฉพาะ $shown ข้อที่ตรงกับสถานะ "$status" ยังมีอีก $hidden ข้อที่ซ่อนไว้',
                            'Showing $shown items for "$status". $hidden more are hidden.',
                          ),
                    style: const TextStyle(height: 1.4),
                  ),
                ),
              ],
            ),
            Wrap(
              spacing: 4,
              children: [
                TextButton(
                  onPressed: onToggle,
                  child: Text(showAll
                      ? context.tr('แสดงเฉพาะของฉัน', 'Only mine')
                      : context.tr('ดูทั้งหมด', 'Show all')),
                ),
                if (onOpenProfile != null)
                  TextButton(
                    onPressed: onOpenProfile,
                    child: Text(context.tr('เปลี่ยนสถานะ', 'Change status')),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// ท้ายเช็กลิสต์: บอกว่าทำอะไรต่อได้ ไม่ให้หน้าจบแบบทางตัน
class _NextStepsCard extends StatelessWidget {
  final bool allDone;
  final bool canShowMore;
  final VoidCallback onShowAll;
  final VoidCallback? onOpenHome;

  const _NextStepsCard({
    required this.allDone,
    required this.canShowMore,
    required this.onShowAll,
    this.onOpenHome,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              allDone
                  ? context.tr('ทำครบแล้ว เก่งมาก!', 'All done, nice work!')
                  : context.tr('ทำอะไรต่อดี', 'What next?'),
              style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Text(
              context.tr(
                'ยังมีเครื่องคำนวณเงินเดือน ภาษี สร้างเรซูเม่ และคู่มือสิทธิแรงงาน ใช้ได้ทุกเมื่อจากหน้าหลัก',
                'Salary and tax calculators, the resume builder and labor-rights guides are always on the home tab.',
              ),
              style: TextStyle(height: 1.5, color: Theme.of(context).colorScheme.onSurfaceVariant),
            ),
            const SizedBox(height: 12),
            if (onOpenHome != null)
              FilledButton.tonalIcon(
                onPressed: onOpenHome,
                icon: const Icon(Icons.apps),
                label: Text(context.tr('ไปดูเครื่องมือทั้งหมด', 'Browse all tools')),
              ),
            if (canShowMore) ...[
              const SizedBox(height: 8),
              OutlinedButton.icon(
                onPressed: onShowAll,
                icon: const Icon(Icons.checklist),
                label: Text(context.tr('ดูเช็กลิสต์ทั้งหมด', 'See the full checklist')),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
