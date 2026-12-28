import 'package:flutter/material.dart';

import '../../../core/i18n/app_language.dart';
import '../../../core/storage/app_storage.dart';
import '../../checklist/domain/checklist_data.dart';
import '../../checklist/domain/checklist_item.dart';
import '../../checklist/presentation/checklist_item_page.dart';
import '../../profile/domain/user_profile.dart';

/// การ์ดบนสุดของหน้าหลัก: เช็กลิสต์หลังเรียนจบแบบย่อ
/// ข้อแรกที่ยังไม่ทำแสดงเต็ม ตามด้วยอีก 2 ข้อ ทุกข้อมีวงกลมให้แตะติ๊กว่าทำแล้ว
/// (เดิมใช้ปุ่ม "ทำแล้ว" แต่เพื่อนหลายคนเข้าใจว่าเป็นป้ายสถานะ และไม่รู้ว่าการ์ดนี้คือเช็กลิสต์)
class NextStepCard extends StatelessWidget {
  final VoidCallback? onOpenChecklist;

  /// แสดงข้อถัดไปกี่ข้อใต้ข้อแรก
  static const upcomingCount = 2;

  const NextStepCard({super.key, this.onOpenChecklist});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<UserProfile?>(
      valueListenable: AppStorage.profile,
      builder: (context, profile, _) => ValueListenableBuilder<Set<String>>(
        valueListenable: AppStorage.completedTasks,
        builder: (context, done, _) => _build(context, profile, done),
      ),
    );
  }

  Widget _build(BuildContext context, UserProfile? profile, Set<String> done) {
    final items = itemsFor(checklistItems, profile);
    if (items.isEmpty) return const SizedBox.shrink();

    final pending = items.where((item) => !done.contains(item.id)).toList();
    final doneCount = items.length - pending.length;
    final scheme = Theme.of(context).colorScheme;
    final muted = scheme.onPrimaryContainer.withValues(alpha: 0.75);

    return Card(
      color: scheme.primaryContainer,
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              pending.isEmpty
                  ? context.tr('ทำครบทุกข้อแล้ว เก่งมาก!', 'All done, nice work!')
                  : context.tr('เช็กลิสต์หลังเรียนจบ', 'After-graduation checklist'),
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 2),
            Text(
              context.tr(
                'ทำไปแล้ว $doneCount จาก ${items.length} ข้อ',
                '$doneCount of ${items.length} done',
              ),
              style: TextStyle(color: muted),
            ),
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: LinearProgressIndicator(
                value: doneCount / items.length,
                minHeight: 6,
              ),
            ),
            if (pending.isNotEmpty) ...[
              const SizedBox(height: 14),
              _CurrentStep(item: pending.first),
              for (final item in pending.skip(1).take(upcomingCount))
                _UpcomingStep(item: item),
            ],
            if (onOpenChecklist != null)
              Align(
                alignment: Alignment.centerLeft,
                child: TextButton(
                  onPressed: onOpenChecklist,
                  child: Text(context.tr(
                    'ดูทั้งหมด ${items.length} ข้อ ›',
                    'See all ${items.length} ›',
                  )),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// วงกลมว่าง แตะแล้วติ๊กว่าทำข้อนั้นแล้ว (พื้นที่กดใหญ่กว่าวงกลม กดง่ายบนมือถือ)
class _TickCircle extends StatelessWidget {
  final ChecklistItem item;
  final double size;

  const _TickCircle({required this.item, required this.size});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Semantics(
      button: true,
      label: context.tr(
        'ติ๊กว่าทำแล้ว: ${item.title}',
        'Mark as done: ${item.titleEn}',
      ),
      child: InkWell(
        key: ValueKey('tick-${item.id}'),
        customBorder: const CircleBorder(),
        onTap: () => AppStorage.setTaskDone(item.id, true),
        child: SizedBox(
          width: 40,
          height: 40,
          child: Center(
            child: Container(
              width: size,
              height: size,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: scheme.primary, width: 2),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// ข้อที่ต้องทำตอนนี้: กล่องสีอ่อน มีรายละเอียดและปุ่มหลักปุ่มเดียว
class _CurrentStep extends StatelessWidget {
  final ChecklistItem item;

  const _CurrentStep({required this.item});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isLight = Theme.of(context).brightness == Brightness.light;

    return Container(
      padding: const EdgeInsets.fromLTRB(4, 6, 14, 14),
      decoration: BoxDecoration(
        color: isLight ? Colors.white : scheme.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _TickCircle(item: item, size: 22),
          const SizedBox(width: 4),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.tr(item.title, item.titleEn),
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, height: 1.4),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    context.tr(item.detail, item.detailEn),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(height: 1.5, color: scheme.onSurfaceVariant),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      FilledButton.icon(
                        onPressed: () => item.route != null
                            ? Navigator.pushNamed(context, item.route!)
                            : openChecklistItem(context, item),
                        icon: const Icon(Icons.arrow_forward),
                        label: Text(item.route != null
                            ? context.tr(item.routeLabel ?? 'เริ่มทำเลย', item.routeLabelEn ?? 'Start')
                            : context.tr('ดูวิธีทำ', 'See how')),
                      ),
                      if (item.route != null)
                        TextButton(
                          onPressed: () => openChecklistItem(context, item),
                          child: Text(context.tr('ดูวิธีทำ', 'See how')),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// ข้อถัดไป: แถวเดียว แตะชื่อเพื่อดูวิธีทำ แตะวงกลมเพื่อติ๊ก
class _UpcomingStep extends StatelessWidget {
  final ChecklistItem item;

  const _UpcomingStep({required this.item});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(top: 4, left: 4),
      child: Row(
        children: [
          _TickCircle(item: item, size: 18),
          const SizedBox(width: 4),
          Expanded(
            child: InkWell(
              borderRadius: BorderRadius.circular(8),
              onTap: () => openChecklistItem(context, item),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Text(
                  context.tr(item.title, item.titleEn),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(color: scheme.onPrimaryContainer.withValues(alpha: 0.85)),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
