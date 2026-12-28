import 'package:flutter/material.dart';

import '../../../core/i18n/app_language.dart';
import '../../../core/storage/app_storage.dart';
import '../../checklist/domain/checklist_data.dart';
import '../../checklist/domain/checklist_item.dart';
import '../../checklist/presentation/checklist_item_page.dart';
import '../../profile/domain/user_profile.dart';

/// การ์ดบนสุดของหน้าหลัก: บอกว่าตอนนี้ควรทำอะไรเป็นอย่างแรก
/// เอาข้อแรกที่ยังไม่ได้ทำจากเช็กลิสต์ (ตามสถานะในโปรไฟล์) มาแสดง พร้อมปุ่มไปทำได้ทันที
class NextStepCard extends StatelessWidget {
  final VoidCallback? onOpenChecklist;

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

    return Card(
      color: scheme.primaryContainer,
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    pending.isEmpty
                        ? context.tr('ทำครบทุกขั้นแล้ว เก่งมาก!', 'All steps done, nice work!')
                        : context.tr('ขั้นต่อไปของคุณ', 'Your next step'),
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
                Text('$doneCount/${items.length}'),
              ],
            ),
            // เพื่อนหลายคนงงว่าการ์ดนี้คืออะไร มีไว้ทำไม จึงอธิบายสั้น ๆ ใต้หัวข้อ
            const SizedBox(height: 4),
            Text(
              context.tr(
                'เรื่องที่คนจบใหม่ควรทำ คัดตามสถานะในโปรไฟล์ เรียงจากเรื่องที่ควรทำก่อน ทำเสร็จแล้วกด “ทำแล้ว” แอปจะขึ้นข้อต่อไปให้',
                'Things new grads should do, picked for your profile and in the order to do them. Tap “Done” when you finish one and the next step appears.',
              ),
              style: TextStyle(
                fontSize: 13,
                height: 1.4,
                color: scheme.onPrimaryContainer.withValues(alpha: 0.75),
              ),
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
              const SizedBox(height: 16),
              _StepPreview(item: pending.first),
              if (pending.length > 1) ...[
                const SizedBox(height: 4),
                const Divider(),
                InkWell(
                  borderRadius: BorderRadius.circular(8),
                  onTap: () => openChecklistItem(context, pending[1]),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Row(
                      children: [
                        Text(
                          context.tr('ถัดไป: ', 'Then: '),
                          style: TextStyle(color: scheme.onPrimaryContainer.withValues(alpha: 0.75)),
                        ),
                        Expanded(
                          child: Text(
                            context.tr(pending[1].title, pending[1].titleEn),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const Icon(Icons.chevron_right, size: 20),
                      ],
                    ),
                  ),
                ),
              ],
            ],
            if (onOpenChecklist != null)
              Align(
                alignment: Alignment.centerLeft,
                child: TextButton(
                  onPressed: onOpenChecklist,
                  child: Text(context.tr('ดูเช็กลิสต์ทั้งหมด', 'See the whole checklist')),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _StepPreview extends StatelessWidget {
  final ChecklistItem item;

  const _StepPreview({required this.item});

  @override
  Widget build(BuildContext context) {
    return Column(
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
          style: const TextStyle(height: 1.5),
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
            TextButton.icon(
              onPressed: () => AppStorage.setTaskDone(item.id, true),
              icon: const Icon(Icons.check, size: 18),
              label: Text(context.tr('ทำแล้ว', 'Done')),
            ),
          ],
        ),
      ],
    );
  }
}
