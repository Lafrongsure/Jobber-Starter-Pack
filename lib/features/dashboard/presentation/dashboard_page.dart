import 'package:flutter/material.dart';

import '../../checklist/presentation/deadline_banner.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final menuItems = [
      const _DashboardItem(
        title: 'ภาษี',
        subtitle: 'คำนวณและวางแผนภาษี',
        icon: Icons.receipt_long,
        color: Colors.indigo,
      ),
      const _DashboardItem(
        title: 'ประกันสังคม',
        subtitle: 'สิทธิและเงินสมทบ',
        icon: Icons.health_and_safety,
        color: Colors.green,
      ),
      const _DashboardItem(
        title: 'เงินเดือน',
        subtitle: 'คำนวณเงินเดือนสุทธิ',
        icon: Icons.payments,
        color: Colors.orange,
      ),
      const _DashboardItem(
        title: 'กฎหมายแรงงาน',
        subtitle: 'สิทธิของพนักงาน',
        icon: Icons.gavel,
        color: Colors.red,
      ),
      const _DashboardItem(
        title: 'การเงิน',
        subtitle: 'วางแผนเงินเดือน',
        icon: Icons.account_balance_wallet,
        color: Colors.teal,
      ),
      const _DashboardItem(
        title: 'การลงทุน',
        subtitle: 'เริ่มต้นลงทุน',
        icon: Icons.trending_up,
        color: Colors.blue,
      ),
      const _DashboardItem(
        title: 'เครดิตและหนี้',
        subtitle: 'จัดการเครดิต',
        icon: Icons.credit_card,
        color: Colors.purple,
      ),
      const _DashboardItem(
        title: 'ต่อรองเงินเดือน',
        subtitle: 'เพิ่มโอกาสได้เงินเดือนดี',
        icon: Icons.handshake,
        color: Colors.brown,
      ),
      const _DashboardItem(
        title: 'สลิปเงินเดือน',
        subtitle: 'อ่านสลิปให้เป็น',
        icon: Icons.description,
        color: Colors.cyan,
      ),
      const _DashboardItem(
        title: 'อีเมลงาน',
        subtitle: 'template อีเมลพร้อมใช้',
        icon: Icons.email_outlined,
        color: Colors.amber,
      ),
      const _DashboardItem(
        title: 'English',
        subtitle: 'ภาษาอังกฤษในการทำงาน',
        icon: Icons.language,
        color: Colors.deepPurple,
      ),
      const _DashboardItem(
        title: 'AI Assistant',
        subtitle: 'ใช้ AI ทำงานให้เร็วขึ้น',
        icon: Icons.smart_toy,
        color: Colors.pink,
      ),
      const _DashboardItem(
        title: 'โปรไฟล์',
        subtitle: 'ข้อมูลของฉัน',
        icon: Icons.person,
        color: Colors.grey,
      ),
    ];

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
          const DeadlineBanner(),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: menuItems.length,
            gridDelegate:
                const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 220,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              // ความสูงคงที่ ไม่ผูกกับความกว้าง การ์ดจะไม่ล้นบนจอแคบ
              mainAxisExtent: 210,
            ),
            itemBuilder: (context, index) {
              final item = menuItems[index];

              return _DashboardCard(
                item: item,
                onTap: () {
                  _openFeature(
                    context,
                    item.title,
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }

  void _openFeature(
    BuildContext context,
    String title,
  ) {
    if (title == 'ภาษี') {
      Navigator.pushNamed(
        context,
        '/tax',
      );
      return;
    }

    if (title == 'เงินเดือน') {
      Navigator.pushNamed(
        context,
        '/salary',
      );
      return;
    }

    if (title == 'ประกันสังคม') {
      Navigator.pushNamed(
        context,
        '/social-security',
      );
      return;
    }
    if (title == 'การเงิน') {
      Navigator.pushNamed(
        context,
        '/financial-planning',
      );
      return;
    }
    if (title == 'การลงทุน') {
      Navigator.pushNamed(
        context,
        '/investment',
      );
      return;
    }
    if (title == 'เครดิตและหนี้') {
      Navigator.pushNamed(
        context,
        '/debt',
      );
      return;
    }
    if (title == 'ต่อรองเงินเดือน') {
      Navigator.pushNamed(
        context,
        '/salary-negotiation',
      );
      return;
    }
    if (title == 'สลิปเงินเดือน') {
      Navigator.pushNamed(
        context,
        '/payslip',
      );
      return;
    }
    if (title == 'กฎหมายแรงงาน') {
      Navigator.pushNamed(
        context,
        '/labor',
      );
      return;
    }
    if (title == 'โปรไฟล์') {
      Navigator.pushNamed(
        context,
        '/profile',
      );
      return;
    }
    if (title == 'อีเมลงาน') {
      Navigator.pushNamed(
        context,
        '/email-templates',
      );
      return;
    }
    if (title == 'English') {
      Navigator.pushNamed(
        context,
        '/english',
      );
      return;
    }
    if (title == 'AI Assistant') {
      Navigator.pushNamed(
        context,
        '/ai',
      );
      return;
    }

    ScaffoldMessenger.of(context)
        .showSnackBar(
      SnackBar(
        content: Text(
          '$title กำลังพัฒนา 🚀',
        ),
      ),
    );
  }
}

class _DashboardItem {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;

  const _DashboardItem({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
  });
}

class _DashboardCard extends StatelessWidget {
  final _DashboardItem item;
  final VoidCallback onTap;

  const _DashboardCard({
    required this.item,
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
            mainAxisAlignment:
                MainAxisAlignment.center,
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: item.color.withValues(alpha: 0.12),
                  borderRadius:
                      BorderRadius.circular(16),
                ),
                child: Icon(
                  item.icon,
                  size: 30,
                  color: item.color,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                item.title,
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
                item.subtitle,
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