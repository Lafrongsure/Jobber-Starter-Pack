import 'package:flutter/material.dart';
import '../../../core/i18n/app_language.dart';
import '../../../core/storage/app_storage.dart';

import '../../checklist/presentation/checklist_page.dart';
import '../../dashboard/presentation/dashboard_page.dart';
import '../../onboarding/presentation/onboarding_page.dart';
import '../../profile/presentation/profile_page.dart';
import '../../../shared/utils/analytics.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() =>
      _MainNavigationState();
}

class _MainNavigationState
    extends State<MainNavigation> {
  int currentIndex = 0;

  @override
  void initState() {
    super.initState();
    countPage('/');

    if (!AppStorage.onboardingDone.value) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _showOnboarding());
    }
  }

  Future<void> _showOnboarding() async {
    // จบหน้าแนะนำแล้วอยู่ที่หน้าหลัก ซึ่งมีการ์ด "เช็กลิสต์หลังเรียนจบ" อยู่บนสุด
    await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        fullscreenDialog: true,
        builder: (_) => const OnboardingPage(),
      ),
    );
    if (mounted) _openTab(0);
  }

  static const _tabPaths = ['/', '/tab/checklist', '/tab/profile'];

  void _openTab(int index) {
    if (index != currentIndex) countPage(_tabPaths[index]);
    setState(() {
      currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      DashboardPage(
        onOpenProfile: () => _openTab(2),
        onOpenChecklist: () => _openTab(1),
      ),
      ChecklistPage(
        onOpenProfile: () => _openTab(2),
        onOpenHome: () => _openTab(0),
      ),
      ProfilePage(onBack: () => _openTab(0)),
    ];

    return Scaffold(
      body: IndexedStack(
        index: currentIndex,
        children: pages,
      ),
      bottomNavigationBar:
          NavigationBar(
        selectedIndex: currentIndex,
        onDestinationSelected: _openTab,
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.home_outlined),
            selectedIcon: const Icon(Icons.home),
            label: context.tr('หน้าหลัก', 'Home'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.fact_check_outlined),
            selectedIcon: const Icon(Icons.fact_check),
            label: context.tr('เช็กลิสต์', 'Checklist'),
          ),
          NavigationDestination(
            icon:
                Icon(Icons.person_outline),
            selectedIcon: const Icon(Icons.person),
            label: context.tr('โปรไฟล์', 'Profile'),
          ),
        ],
      ),
    );
  }
}
