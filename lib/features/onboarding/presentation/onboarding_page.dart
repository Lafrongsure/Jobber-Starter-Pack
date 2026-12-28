import 'package:flutter/material.dart';
import '../../../shared/widgets/emoji_icon.dart';

import '../../../core/i18n/app_language.dart';
import '../../../core/storage/app_storage.dart';
import '../../profile/domain/user_profile.dart';
import '../../../shared/widgets/palette_picker.dart';

/// หน้าแนะนำตอนเปิดแอปครั้งแรก 3 ขั้น
/// pop(true) = ผู้ใช้กด "ไปที่เช็กลิสต์"
class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final _pageController = PageController();
  final _nameController = TextEditingController();

  int _page = 0;
  CareerStatus _status = CareerStatus.seeking;
  bool _hasStudentLoan = false;
  bool _needsMilitaryService = false;

  static const _pageCount = 3;

  @override
  void initState() {
    super.initState();

    final profile = AppStorage.profile.value;
    if (profile != null) {
      _nameController.text = profile.name;
      _status = profile.status;
      _hasStudentLoan = profile.hasStudentLoan;
      _needsMilitaryService = profile.needsMilitaryService;
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _saveProfile() async {
    final current = AppStorage.profile.value ?? const UserProfile();

    await AppStorage.saveProfile(
      current.copyWith(
        name: _nameController.text.trim(),
        status: _status,
        hasStudentLoan: _hasStudentLoan,
        needsMilitaryService: _needsMilitaryService,
      ),
    );
  }

  Future<void> _next() async {
    FocusScope.of(context).unfocus();

    if (_page == 1) {
      await _saveProfile();
    }

    if (_page < _pageCount - 1) {
      await _pageController.nextPage(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );
    } else {
      await _finish(true);
    }
  }

  Future<void> _finish(bool openChecklist) async {
    await AppStorage.completeOnboarding();

    if (mounted) {
      Navigator.of(context).pop(openChecklist);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final isLast = _page == _pageCount - 1;

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        actions: [
          TextButton(
            onPressed: () => AppStorage.saveLanguage(
              context.isEnglish ? AppLanguage.th : AppLanguage.en,
            ),
            child: Text(context.isEnglish ? 'ไทย' : 'EN'),
          ),
          TextButton(
            onPressed: () => _finish(false),
            child: Text(context.tr('ข้าม', 'Skip')),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView(
                controller: _pageController,
                onPageChanged: (page) => setState(() => _page = page),
                children: [
                  _welcomePage(context),
                  _profilePage(context),
                  _readyPage(context),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
              child: Row(
                children: [
                  for (var i = 0; i < _pageCount; i++)
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      margin: const EdgeInsets.only(right: 6),
                      width: i == _page ? 20 : 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: i == _page ? colors.primary : colors.outlineVariant,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  const Spacer(),
                  FilledButton(
                    onPressed: _next,
                    child: Text(
                      isLast
                          ? context.tr('เริ่มใช้งาน', 'Get started')
                          : context.tr('ถัดไป', 'Next'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _welcomePage(BuildContext context) {
    final points = [
      context.tr('เงินเดือนจริง ภาษี ประกันสังคม', 'Take-home pay, tax, social security'),
      context.tr('สิทธิพนักงานและกฎหมายแรงงาน', 'Your rights and labor law'),
      context.tr('อีเมลงาน เรซูเม่ เตรียมสัมภาษณ์', 'Work emails, resume, interviews'),
      context.tr('เช็กลิสต์และเตือนวันสำคัญ', 'A checklist and deadline reminders'),
    ];

    return _OnboardingStep(
      emoji: '👋',
      title: context.tr('ยินดีต้อนรับสู่ Jobber Starter Pack', 'Welcome to Jobber Starter Pack'),
      subtitle: context.tr(
        'ตัวช่วยสำหรับเด็กจบใหม่ ที่ยังไม่รู้ว่าหลังเรียนจบต้องทำอะไรบ้าง',
        "A helper for new graduates who aren't sure what to do next.",
      ),
      children: [
        for (final point in points)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.check_circle_outline, size: 20, color: Theme.of(context).colorScheme.primary),
                const SizedBox(width: 10),
                Expanded(child: Text(point, style: const TextStyle(fontSize: 16))),
              ],
            ),
          ),
        const SizedBox(height: 12),
        Text(
          context.tr('เลือกสีที่ชอบ', 'Pick a color you like'),
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 10),
        const PalettePicker(),
        const SizedBox(height: 4),
        Text(
          context.tr('เปลี่ยนทีหลังได้ในหน้าโปรไฟล์', 'You can change it later in Profile'),
          style: TextStyle(fontSize: 12, color: Theme.of(context).colorScheme.onSurfaceVariant),
        ),
        const SizedBox(height: 8),
        Text(
          context.tr(
            'ข้อมูลทั้งหมดเก็บในเครื่องนี้เท่านั้น',
            'Everything stays on this device.',
          ),
          style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant),
        ),
      ],
    );
  }

  Widget _profilePage(BuildContext context) {
    final english = context.isEnglish;

    return _OnboardingStep(
      emoji: '🙋',
      title: context.tr('เล่าเกี่ยวกับตัวเองนิดนึง', 'Tell us a little about you'),
      subtitle: context.tr(
        'แอปจะคัดเช็กลิสต์และการเตือนให้ตรงกับคุณ แก้ทีหลังได้ในหน้าโปรไฟล์',
        'We use this to tailor your checklist and reminders. You can change it later in Profile.',
      ),
      children: [
        TextField(
          controller: _nameController,
          textInputAction: TextInputAction.done,
          decoration: InputDecoration(
            labelText: context.tr('ชื่อเล่น (ไม่ใส่ก็ได้)', 'Nickname (optional)'),
            border: const OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          context.tr('ตอนนี้คุณ…', 'Right now you are…'),
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final status in CareerStatus.values)
              ChoiceChip(
                label: Text(english ? status.labelEn : status.label),
                selected: _status == status,
                onSelected: (_) => setState(() => _status = status),
              ),
          ],
        ),
        const SizedBox(height: 8),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(context.tr('มีหนี้ กยศ.', 'I have a student loan (กยศ.)')),
          value: _hasStudentLoan,
          onChanged: (value) => setState(() => _hasStudentLoan = value),
        ),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(context.tr(
            'ยังต้องเข้ารับการตรวจเลือกทหาร',
            'I still need to attend military selection',
          )),
          value: _needsMilitaryService,
          onChanged: (value) => setState(() => _needsMilitaryService = value),
        ),
      ],
    );
  }

  Widget _readyPage(BuildContext context) {
    return _OnboardingStep(
      emoji: '🚀',
      title: context.tr('ทำทีละขั้น ไม่ต้องรีบ', 'One step at a time'),
      subtitle: context.tr(
        'บนสุดของหน้าหลักจะมีการ์ด "เช็กลิสต์หลังเรียนจบ" บอกว่าตอนนี้ควรทำอะไร '
        'กดปุ่มในการ์ดแล้วไปทำได้เลย ทำเสร็จแตะวงกลมหน้าข้อนั้น ข้อต่อไปจะขึ้นมาเอง',
        'The top of Home shows your "After-graduation checklist". Tap its button to do a step, '
        'then tap the circle next to it and the next step appears.',
      ),
      children: [
        Text(
          context.tr(
            'อยากให้มือถือเตือนวันสำคัญ เช่น หมดเขตยื่นภาษี กดปุ่มปฏิทินมุมขวาบนของหน้าเช็กลิสต์',
            'Want your phone to remind you of deadlines like tax filing? Tap the calendar button at the top of the checklist.',
          ),
          style: const TextStyle(fontSize: 15, height: 1.5),
        ),
        const SizedBox(height: 12),
        Text(
          context.tr(
            'หาเครื่องมือเร็วๆ ใช้ช่องค้นหาที่หน้าหลัก',
            'To find a tool fast, use the search box on Home.',
          ),
          style: const TextStyle(fontSize: 15, height: 1.5),
        ),
      ],
    );
  }
}

class _OnboardingStep extends StatelessWidget {
  final String emoji;
  final String title;
  final String subtitle;
  final List<Widget> children;

  const _OnboardingStep({
    required this.emoji,
    required this.title,
    required this.subtitle,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 16),
      children: [
        Align(alignment: Alignment.centerLeft, child: EmojiIcon(emoji, size: 36)),
        const SizedBox(height: 12),
        Text(
          title,
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Text(
          subtitle,
          style: TextStyle(
            fontSize: 15,
            height: 1.5,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 24),
        ...children,
      ],
    );
  }
}
