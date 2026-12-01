import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/config/app_info.dart';

import '../../../core/storage/app_storage.dart';
import '../domain/user_profile.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final nameController = TextEditingController();
  final salaryController = TextEditingController();

  CareerStatus status = CareerStatus.seeking;
  bool hasStudentLoan = false;
  bool needsMilitaryService = false;

  @override
  void initState() {
    super.initState();
    _applyProfile();

    // อัปเดตช่องกรอกเมื่อโปรไฟล์ถูกเปลี่ยนจากที่อื่น (เช่น นำข้อมูลสำรองกลับมา)
    AppStorage.profile.addListener(_onProfileChanged);
  }

  void _onProfileChanged() {
    if (!mounted) return;
    setState(_applyProfile);
  }

  void _applyProfile() {
    final saved = AppStorage.profile.value;

    nameController.text = saved?.name ?? '';
    salaryController.text = saved != null && saved.monthlySalary > 0
        ? saved.monthlySalary.toStringAsFixed(0)
        : '';
    status = saved?.status ?? CareerStatus.seeking;
    hasStudentLoan = saved?.hasStudentLoan ?? false;
    needsMilitaryService = saved?.needsMilitaryService ?? false;
  }

  @override
  void dispose() {
    AppStorage.profile.removeListener(_onProfileChanged);
    nameController.dispose();
    salaryController.dispose();
    super.dispose();
  }

  Future<void> save() async {
    final profile = UserProfile(
      name: nameController.text.trim(),
      status: status,
      monthlySalary: double.tryParse(
            salaryController.text.replaceAll(',', ''),
          ) ??
          0,
      hasStudentLoan: hasStudentLoan,
      needsMilitaryService: needsMilitaryService,
    );

    FocusScope.of(context).unfocus();

    await AppStorage.saveProfile(profile);

    if (!mounted) return;

    setState(() {});

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('บันทึกโปรไฟล์แล้ว ✅ เช็กลิสต์ปรับตามข้อมูลของคุณแล้ว'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isFirstTime = AppStorage.profile.value == null;

    return Scaffold(
      appBar: AppBar(
        title: const Text('โปรไฟล์'),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            isFirstTime ? 'มาทำความรู้จักกันก่อน 👋' : 'ข้อมูลของฉัน 👤',
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'ใช้ปรับเช็กลิสต์ให้ตรงกับคุณ และกรอกเงินเดือนให้อัตโนมัติ '
            'ข้อมูลเก็บไว้ในเครื่องนี้เท่านั้น',
            style: TextStyle(color: Colors.grey.shade600),
          ),
          const SizedBox(height: 24),
          TextField(
            controller: nameController,
            decoration: const InputDecoration(
              labelText: 'ชื่อเล่น',
              prefixIcon: Icon(Icons.badge_outlined),
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'ตอนนี้คุณ…',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final option in CareerStatus.values)
                ChoiceChip(
                  label: Text(option.label),
                  selected: status == option,
                  onSelected: (_) {
                    setState(() {
                      status = option;
                    });
                  },
                ),
            ],
          ),
          if (status == CareerStatus.working ||
              status == CareerStatus.freelance) ...[
            const SizedBox(height: 16),
            TextField(
              controller: salaryController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                labelText: 'รายได้ต่อเดือน',
                hintText: 'เช่น 25000',
                prefixIcon: Icon(Icons.payments),
                border: OutlineInputBorder(),
              ),
            ),
          ],
          const SizedBox(height: 16),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('มีหนี้ กยศ. / กรอ.'),
            value: hasStudentLoan,
            onChanged: (value) {
              setState(() {
                hasStudentLoan = value;
              });
            },
          ),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('ยังต้องเข้ารับการตรวจเลือกทหาร'),
            subtitle: const Text(
              'ผู้ชายที่ยังไม่ผ่าน รด. ปี 3 และยังไม่เคยเข้ารับการตรวจเลือก',
            ),
            value: needsMilitaryService,
            onChanged: (value) {
              setState(() {
                needsMilitaryService = value;
              });
            },
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: save,
              icon: const Icon(Icons.save),
              label: const Text('บันทึก'),
            ),
          ),
          const SizedBox(height: 32),
          const Divider(),
          const SizedBox(height: 16),
          const Text(
            '✨ เพิ่มเติม',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          if (kIsWeb)
            _moreTile(
              Icons.install_mobile,
              'ติดตั้งเป็นแอปบนมือถือ',
              '/install',
            ),
          _moreTile(Icons.qr_code, 'แชร์แอปให้เพื่อน', '/share'),
          _moreTile(Icons.backup_outlined, 'สำรอง / ย้ายข้อมูล', '/backup'),
          if (AppInfo.feedbackFormUrl.isNotEmpty)
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.feedback_outlined),
              title: const Text('ส่งความคิดเห็น / แจ้งปัญหา'),
              trailing: const Icon(Icons.open_in_new, size: 20),
              onTap: () => launchUrl(
                Uri.parse(AppInfo.feedbackFormUrl),
                mode: LaunchMode.externalApplication,
              ),
            ),
          const SizedBox(height: 16),
          const Divider(),
          const SizedBox(height: 16),
          const Text(
            '🎨 หน้าตาแอป',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          ValueListenableBuilder<ThemeMode>(
            valueListenable: AppStorage.themeMode,
            builder: (context, mode, _) {
              return SegmentedButton<ThemeMode>(
                segments: const [
                  ButtonSegment(
                    value: ThemeMode.system,
                    icon: Icon(Icons.brightness_auto),
                    label: Text('ตามระบบ'),
                  ),
                  ButtonSegment(
                    value: ThemeMode.light,
                    icon: Icon(Icons.light_mode),
                    label: Text('สว่าง'),
                  ),
                  ButtonSegment(
                    value: ThemeMode.dark,
                    icon: Icon(Icons.dark_mode),
                    label: Text('มืด'),
                  ),
                ],
                selected: {mode},
                onSelectionChanged: (selection) {
                  AppStorage.saveThemeMode(selection.first);
                },
              );
            },
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _moreTile(IconData icon, String title, String route) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon),
      title: Text(title),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => Navigator.pushNamed(context, route),
    );
  }
}
