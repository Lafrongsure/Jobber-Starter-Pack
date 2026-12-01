import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../../core/storage/app_storage.dart';
import '../../checklist/presentation/deadline_banner.dart';
import '../../profile/domain/user_profile.dart';
import '../domain/feature_catalog.dart';
import 'category_page.dart';

class DashboardPage extends StatefulWidget {
  /// เปิดแท็บโปรไฟล์ (ส่งมาจาก MainNavigation)
  final VoidCallback? onOpenProfile;

  const DashboardPage({
    super.key,
    this.onOpenProfile,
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

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Jobber Starter Pack',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: false,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: searchController,
            onChanged: (value) => setState(() => query = value),
            decoration: InputDecoration(
              hintText: 'ค้นหา เช่น ภาษี, OT, เรซูเม่',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: query.isEmpty
                  ? null
                  : IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () {
                        searchController.clear();
                        setState(() => query = '');
                      },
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
                    'ไม่พบเครื่องมือที่ค้นหา ลองใช้คำอื่นดูนะ',
                    style: TextStyle(color: Colors.grey.shade600),
                  ),
                ),
              ),
            for (final item in results) FeatureTile(item: item),
          ] else ...[
            _WelcomeCard(onOpenProfile: widget.onOpenProfile),
            const _InstallTipCard(),
            const DeadlineBanner(),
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
                  color: category.color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(
                  category.icon,
                  size: 28,
                  color: category.color,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                category.title,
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
                category.subtitle,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey.shade600,
                ),
              ),
            ],
          ),
        ),
      ),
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
          color: Colors.indigo.withValues(alpha: 0.08),
          margin: const EdgeInsets.only(bottom: 12),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'ยินดีต้อนรับ เด็กจบใหม่! 🎓',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'บอกเราสั้น ๆ ว่าตอนนี้คุณอยู่ตรงไหน '
                  'แอปจะทำเช็กลิสต์และเตือนเดดไลน์ที่ตรงกับคุณ (ใช้เวลา 30 วินาที)',
                  style: TextStyle(height: 1.5),
                ),
                const SizedBox(height: 12),
                FilledButton.icon(
                  onPressed: onOpenProfile,
                  icon: const Icon(Icons.arrow_forward),
                  label: const Text('เริ่มตั้งค่า'),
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
                const Text(
                  '📲 ติดตั้งเป็นแอปบนมือถือ',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                const Text('เพิ่มไอคอนลงหน้าจอโฮม เปิดได้ทันทีแบบเต็มจอ'),
                Wrap(
                  alignment: WrapAlignment.end,
                  spacing: 4,
                  children: [
                    TextButton(
                      onPressed: AppStorage.dismissInstallTip,
                      child: const Text('ไม่ต้องแล้ว'),
                    ),
                    TextButton(
                      onPressed: () =>
                          Navigator.pushNamed(context, '/install'),
                      child: const Text('ดูวิธี'),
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
