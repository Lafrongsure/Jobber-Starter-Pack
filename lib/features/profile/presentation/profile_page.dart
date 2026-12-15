import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../../../shared/widgets/feedback.dart';
import '../../../shared/widgets/palette_picker.dart';
import '../../../core/i18n/app_language.dart';


import '../../../core/storage/app_storage.dart';
import '../domain/user_profile.dart';

class ProfilePage extends StatefulWidget {
  /// อยู่ในแท็บล่าง: ปุ่มย้อนกลับพาไปหน้าหลัก (เปิดเป็นหน้าแยกจะใช้ปุ่มย้อนกลับปกติ)
  final VoidCallback? onBack;

  const ProfilePage({super.key, this.onBack});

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
      SnackBar(
        content: Text(
          context.tr(
            'บันทึกโปรไฟล์แล้ว ✅ เช็กลิสต์ปรับตามข้อมูลของคุณแล้ว',
            'Profile saved ✅ Your checklist has been updated.',
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isFirstTime = AppStorage.profile.value == null;

    return Scaffold(
      appBar: AppBar(
        leading: widget.onBack == null
            ? null
            : IconButton(
                tooltip: context.tr('กลับหน้าหลัก', 'Back to Home'),
                icon: const Icon(Icons.arrow_back),
                onPressed: widget.onBack,
              ),
        title: Text(context.tr('โปรไฟล์', 'Profile')),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            isFirstTime
                ? context.tr('มาทำความรู้จักกันก่อน', "Let's get to know you 👋")
                : context.tr('ข้อมูลของฉัน', 'My info'),
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            context.tr(
              'ใช้ปรับเช็กลิสต์ให้ตรงกับคุณ และกรอกเงินเดือนให้อัตโนมัติ '
                  'ข้อมูลเก็บไว้ในเครื่องนี้เท่านั้น',
              'Used to tailor your checklist and pre-fill your salary. '
                  'Saved on this device only.',
            ),
            style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant),
          ),
          const SizedBox(height: 24),
          TextField(
            controller: nameController,
            decoration: InputDecoration(
              labelText: context.tr('ชื่อเล่น', 'Nickname'),
              prefixIcon: Icon(Icons.badge_outlined),
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            context.tr('ตอนนี้คุณ…', 'Right now you are…'),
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
                  label: Text(context.tr(option.label, option.labelEn)),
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
              decoration: InputDecoration(
                labelText: context.tr('รายได้ต่อเดือน', 'Monthly income'),
                hintText: context.tr('เช่น 25000', 'e.g. 25000'),
                prefixIcon: Icon(Icons.payments),
                border: OutlineInputBorder(),
              ),
            ),
          ],
          const SizedBox(height: 16),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(context.tr('มีหนี้ กยศ. / กรอ.', 'Have a student loan (กยศ./กรอ.)')),
            value: hasStudentLoan,
            onChanged: (value) {
              setState(() {
                hasStudentLoan = value;
              });
            },
          ),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(
              context.tr(
                'ยังต้องเข้ารับการตรวจเลือกทหาร',
                'Still need to attend military selection',
              ),
            ),
            subtitle: Text(
              context.tr(
                'ผู้ชายที่ยังไม่ผ่าน รด. ปี 3 และยังไม่เคยเข้ารับการตรวจเลือก',
                'Men without 3 years of ROTC (รด.) who have not been through selection',
              ),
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
              label: Text(context.tr('บันทึก', 'Save')),
            ),
          ),
          const SizedBox(height: 32),
          const Divider(),
          const SizedBox(height: 16),
          Text(
            context.tr('เพิ่มเติม', 'More'),
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          if (kIsWeb)
            _moreTile(
              Icons.install_mobile,
              context.tr('ติดตั้งเป็นแอปบนมือถือ', 'Install on your phone'),
              '/install',
            ),
          _moreTile(
            Icons.edit_calendar_outlined,
            context.tr('เพิ่มวันสำคัญลงปฏิทิน', 'Add deadlines to calendar'),
            '/calendar',
          ),
          _moreTile(
            Icons.waving_hand_outlined,
            context.tr('ดูหน้าแนะนำแอปอีกครั้ง', 'Show the welcome tour again'),
            '/welcome',
          ),
          _moreTile(
            Icons.qr_code,
            context.tr('แชร์แอปให้เพื่อน', 'Share with friends'),
            '/share',
          ),
          _moreTile(
            Icons.backup_outlined,
            context.tr('สำรอง / ย้ายข้อมูล', 'Backup & restore'),
            '/backup',
          ),
          if (feedbackEnabled)
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.feedback_outlined),
              title: Text(context.tr('ส่งความคิดเห็น / แจ้งปัญหา', 'Send feedback / report a problem')),
              trailing: const Icon(Icons.open_in_new, size: 20),
              onTap: () => openFeedback(context),
            ),
          const SizedBox(height: 16),
          const Divider(),
          const SizedBox(height: 16),
          Text(
            context.tr('หน้าตาแอป', 'Appearance'),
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
                segments: [
                  ButtonSegment(
                    value: ThemeMode.system,
                    icon: const Icon(Icons.brightness_auto),
                    label: Text(context.tr('ตามระบบ', 'System')),
                  ),
                  ButtonSegment(
                    value: ThemeMode.light,
                    icon: const Icon(Icons.light_mode),
                    label: Text(context.tr('สว่าง', 'Light')),
                  ),
                  ButtonSegment(
                    value: ThemeMode.dark,
                    icon: const Icon(Icons.dark_mode),
                    label: Text(context.tr('มืด', 'Dark')),
                  ),
                ],
                selected: {mode},
                onSelectionChanged: (selection) {
                  AppStorage.saveThemeMode(selection.first);
                },
              );
            },
          ),
          const SizedBox(height: 16),
          Text(
            context.tr('สีของแอป', 'App color'),
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 10),
          const PalettePicker(),
          const SizedBox(height: 24),
          const Text(
            'ภาษา / Language',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            context.tr(
              'เปลี่ยนภาษาของเมนูและปุ่ม (เนื้อหาบางส่วนยังเป็นภาษาไทย)',
              'Changes menus and buttons (some content stays in Thai)',
            ),
            style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant, fontSize: 12),
          ),
          const SizedBox(height: 12),
          ValueListenableBuilder<AppLanguage>(
            valueListenable: AppStorage.language,
            builder: (context, language, _) {
              return SegmentedButton<AppLanguage>(
                segments: const [
                  ButtonSegment(
                    value: AppLanguage.th,
                    label: Text('ไทย'),
                  ),
                  ButtonSegment(
                    value: AppLanguage.en,
                    label: Text('English'),
                  ),
                ],
                selected: {language},
                onSelectionChanged: (selection) {
                  AppStorage.saveLanguage(selection.first);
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
