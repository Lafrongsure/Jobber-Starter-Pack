import 'package:flutter/material.dart';
import '../../salary/presentation/salary_page.dart';
import '../../tax/presentation/tax_page.dart';
import '../../social_security/presentation/social_security_page.dart';

class MenuItem {
  final String title;
  final String subtitle;
  final IconData icon;

  const MenuItem({
    required this.title,
    required this.subtitle,
    required this.icon,
  });
}

const menuItems = [
  MenuItem(
    title: 'ภาษี',
    subtitle: 'รู้จักภาษีเงินได้',
    icon: Icons.receipt_long,
  ),
  MenuItem(
    title: 'ประกันสังคม',
    subtitle: 'สิทธิและเงินสมทบ',
    icon: Icons.health_and_safety,
  ),
  MenuItem(
    title: 'เงินเดือนและสวัสดิการ',
    subtitle: 'อ่านข้อเสนอให้เป็น',
    icon: Icons.payments,
  ),
  MenuItem(
    title: 'กฎหมายแรงงาน',
    subtitle: 'สิทธิที่ควรรู้',
    icon: Icons.gavel,
  ),
  MenuItem(
    title: 'การวางแผนการเงิน',
    subtitle: 'จัดการเงินเดือน',
    icon: Icons.account_balance_wallet,
  ),
  MenuItem(
    title: 'การลงทุน',
    subtitle: 'เริ่มต้นลงทุน',
    icon: Icons.trending_up,
  ),
  MenuItem(
    title: 'เครดิตและหนี้',
    subtitle: 'สร้างเครดิตที่ดี',
    icon: Icons.credit_card,
  ),
  MenuItem(
    title: 'ต่อรองเงินเดือน',
    subtitle: 'เพิ่มโอกาสได้ข้อเสนอที่ดี',
    icon: Icons.handshake,
  ),
  MenuItem(
    title: 'อ่านสลิปเงินเดือน',
    subtitle: 'เข้าใจเงินที่ได้รับ',
    icon: Icons.description,
  ),
  MenuItem(
    title: 'ภาษาอังกฤษ',
    subtitle: 'ใช้ภาษาในการทำงาน',
    icon: Icons.language,
  ),
  MenuItem(
    title: 'AI Assistant',
    subtitle: 'ให้ AI ช่วยเรื่องงาน',
    icon: Icons.smart_toy,
  ),
  MenuItem(
    title: 'โปรไฟล์',
    subtitle: 'ข้อมูลของฉัน',
    icon: Icons.person,
  ),
];

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Jobber Starter Pack',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'สวัสดี 👋',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              'เรื่องสำคัญที่เด็กจบใหม่ควรรู้ก่อนเริ่มทำงาน',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey.shade600,
              ),
            ),

            const SizedBox(height: 24),

            const Text(
              'เรียนรู้เรื่องอะไรดี?',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 16),

            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: menuItems.length,
              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.95,
              ),
              itemBuilder: (context, index) {
                final item = menuItems[index];

                return _FeatureCard(item: item);
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  final MenuItem item;

  const _FeatureCard({
    required this.item,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          if (item.title == 'ภาษี') {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const TaxPage(),
              ),
            );
          } else if (item.title == 'เงินเดือนและสวัสดิการ') {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const SalaryPage(),
              ),
            );
          } else if (item.title == 'ประกันสังคม') {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const SocialSecurityPage(),
              ),
            );
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content:
                    Text('${item.title} กำลังพัฒนา 🚀'),
              ),
            );
          }
        },
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                item.icon,
                size: 36,
                color: Theme.of(context).colorScheme.primary,
              ),

              const Spacer(),

              Text(
                item.title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 6),

              Text(
                item.subtitle,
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