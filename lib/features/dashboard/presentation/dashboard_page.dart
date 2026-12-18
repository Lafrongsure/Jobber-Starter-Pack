import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../../../shared/widgets/emoji_icon.dart';
import '../../../core/i18n/app_language.dart';

import '../../../core/storage/app_storage.dart';
import '../../checklist/presentation/deadline_banner.dart';
import '../../profile/domain/user_profile.dart';
import '../domain/feature_catalog.dart';
import 'category_page.dart';
import 'next_step_card.dart';

class DashboardPage extends StatefulWidget {
  /// เปิดแท็บโปรไฟล์ (ส่งมาจาก MainNavigation)
  final VoidCallback? onOpenProfile;

  /// เปิดแท็บเช็กลิสต์
  final VoidCallback? onOpenChecklist;

  const DashboardPage({
    super.key,
    this.onOpenProfile,
    this.onOpenChecklist,
  });

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final searchController = TextEditingController();
  String query = '';

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  void _clearSearch() {
    searchController.clear();
    FocusScope.of(context).unfocus();
    setState(() => query = '');
  }

  void _openCategory(FeatureCategory category) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CategoryPage(category: category),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final results = searchFeatures(query);
    final double textScale = (MediaQuery.textScalerOf(context).scale(16) / 16)
        .clamp(1.0, 3.0)
        .toDouble();

    final searching = query.trim().isNotEmpty;

    return Scaffold(
      appBar: AppBar(
        // ตอนดูผลค้นหา มีปุ่มกลับไปหน้าหลัก (ล้างคำค้น)
        leading: searching
            ? IconButton(
                tooltip: context.tr('กลับหน้าหลัก', 'Back to Home'),
                icon: const Icon(Icons.arrow_back),
                onPressed: _clearSearch,
              )
            : null,
        title: const Text(
          'Jobber Starter Pack',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: false,
        actions: [
          // เปลี่ยนภาษาได้จากหน้าหลักทันที (คนอ่านไทยไม่ออกจะได้หาเจอ)
          TextButton.icon(
            onPressed: () => AppStorage.saveLanguage(
              context.isEnglish ? AppLanguage.th : AppLanguage.en,
            ),
            icon: const Icon(Icons.language),
            label: Text(context.isEnglish ? 'ไทย' : 'EN'),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: searchController,
            onChanged: (value) => setState(() => query = value),
            decoration: InputDecoration(
              hintText: context.tr(
                'ค้นหา เช่น ภาษี, OT, เรซูเม่',
                'Search e.g. tax, OT, resume',
              ),
              prefixIcon: const Icon(Icons.search),
              suffixIcon: query.isEmpty
                  ? null
                  : IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: _clearSearch,
                    ),
              border: const OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          if (query.trim().isNotEmpty) ...[
            if (results.isEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 24),
                child: Center(
                  child: Text(
                    context.tr(
                      'ไม่พบเครื่องมือที่ค้นหา ลองใช้คำอื่นดูนะ',
                      'No tools found. Try another word.',
                    ),
                    style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant),
                  ),
                ),
              ),
            for (final item in results) FeatureTile(item: item),
          ] else ...[
            _WelcomeCard(onOpenProfile: widget.onOpenProfile),
            NextStepCard(onOpenChecklist: widget.onOpenChecklist),
            const _InstallTipCard(),
            const DeadlineBanner(),
            const _ForYouSection(),
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Text(
                context.tr('หมวดทั้งหมด', 'All categories'),
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: featureCategories.length,
              gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 220,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                // ความสูงไม่ผูกกับความกว้าง (ไม่ล้นบนจอแคบ)
                // และสูงขึ้นตามขนาดตัวอักษรที่ผู้ใช้ตั้งไว้
                mainAxisExtent: 110 + 110 * textScale,
              ),
              itemBuilder: (context, index) {
                final category = featureCategories[index];

                return _CategoryCard(
                  category: category,
                  onTap: () => _openCategory(category),
                );
              },
            ),
          ],
        ],
      ),
    );
  }
}

class _CategoryCard extends StatelessWidget {
  final FeatureCategory category;
  final VoidCallback onTap;

  const _CategoryCard({
    required this.category,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(
                  category.icon,
                  size: 28,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                context.tr(category.title, category.titleEn),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                context.tr(category.subtitle, category.subtitleEn),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 12,
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// ทางลัดไปเครื่องมือที่น่าจะต้องใช้ตอนนี้ ตามโปรไฟล์และช่วงเวลา
class _ForYouSection extends StatelessWidget {
  const _ForYouSection();

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<UserProfile?>(
      valueListenable: AppStorage.profile,
      builder: (context, profile, _) {
        final items = recommendedFor(profile, DateTime.now());
        if (items.isEmpty) return const SizedBox.shrink();

        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.tr('แนะนำสำหรับคุณตอนนี้', 'Suggested for you'),
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final item in items)
                    ActionChip(
                      avatar: EmojiIcon(item.emoji, size: 18, boxed: false),
                      label: Text(context.tr(item.title, item.titleEn)),
                      onPressed: () => Navigator.pushNamed(context, item.route),
                    ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

/// แสดงเฉพาะผู้ใช้ใหม่ที่ยังไม่ได้ตั้งค่าโปรไฟล์
class _WelcomeCard extends StatelessWidget {
  final VoidCallback? onOpenProfile;

  const _WelcomeCard({this.onOpenProfile});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<UserProfile?>(
      valueListenable: AppStorage.profile,
      builder: (context, profile, _) {
        if (profile != null) return const SizedBox.shrink();

        return Card(
          color: Theme.of(context).colorScheme.primaryContainer,
          margin: const EdgeInsets.only(bottom: 12),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.tr('ยินดีต้อนรับ เด็กจบใหม่!', 'Welcome, new grad!'),
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  context.tr(
                    'บอกเราสั้น ๆ ว่าตอนนี้คุณอยู่ตรงไหน '
                        'แอปจะทำเช็กลิสต์และเตือนเดดไลน์ที่ตรงกับคุณ (ใช้เวลา 30 วินาที)',
                    'Tell us where you are now and the app will tailor your '
                        'checklist and deadline reminders (takes 30 seconds).',
                  ),
                  style: TextStyle(height: 1.5),
                ),
                const SizedBox(height: 12),
                FilledButton.icon(
                  onPressed: onOpenProfile,
                  icon: const Icon(Icons.arrow_forward),
                  label: Text(context.tr('เริ่มตั้งค่า', 'Get started')),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

/// บนเว็บ: ชวนติดตั้งเป็นแอปบนหน้าจอโฮม (ปิดได้ และจำไว้)
class _InstallTipCard extends StatelessWidget {
  const _InstallTipCard();

  @override
  Widget build(BuildContext context) {
    if (!kIsWeb) return const SizedBox.shrink();

    return ValueListenableBuilder<bool>(
      valueListenable: AppStorage.installTipDismissed,
      builder: (context, dismissed, _) {
        if (dismissed) return const SizedBox.shrink();

        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 8, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.tr('ติดตั้งเป็นแอปบนมือถือ', 'Install on your phone'),
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(
                  context.tr(
                    'เพิ่มไอคอนลงหน้าจอโฮม เปิดได้ทันทีแบบเต็มจอ',
                    'Add an icon to your home screen and open it full screen.',
                  ),
                ),
                Wrap(
                  alignment: WrapAlignment.end,
                  spacing: 4,
                  children: [
                    TextButton(
                      onPressed: AppStorage.dismissInstallTip,
                      child: Text(context.tr('ไม่ต้องแล้ว', 'No thanks')),
                    ),
                    TextButton(
                      onPressed: () =>
                          Navigator.pushNamed(context, '/install'),
                      child: Text(context.tr('ดูวิธี', 'Show me how')),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
