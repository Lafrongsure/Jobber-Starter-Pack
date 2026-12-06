import 'package:flutter/material.dart';
import '../../../shared/widgets/emoji_icon.dart';
import '../../../shared/widgets/thai_content_notice.dart';
import '../../../core/i18n/app_language.dart';
import '../../../shared/widgets/source_note.dart';
import '../../../core/config/data_sources.dart';

import '../../../shared/utils/format.dart';

import '../domain/labor_law_data.dart';
import '../domain/severance_calculator.dart';
import 'labor_situation_page.dart';

class LaborLawPage extends StatelessWidget {
  const LaborLawPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: Text(context.tr('กฎหมายแรงงาน', 'Labor law')),
          centerTitle: true,
          bottom: TabBar(
            tabs: [
              Tab(text: context.tr('เจอปัญหา', 'Situations')),
              Tab(text: context.tr('สิทธิพื้นฐาน', 'Basic rights')),
              Tab(text: context.tr('ค่าชดเชย', 'Severance')),
            ],
          ),
        ),
        body: ThaiContentNotice(
        child: const TabBarView(
          children: [
            _SituationsTab(),
            _RightsTab(),
            _SeveranceTab(),
          ],
        ),
      ),
      ),
    );
  }
}

/// กล่องคำเตือน + เบอร์ติดต่อ ใช้ท้ายทุกแท็บ
class LaborDisclaimer extends StatelessWidget {
  const LaborDisclaimer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(top: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SourceNote(
            label: 'พ.ร.บ.คุ้มครองแรงงาน (ถึงฉบับที่ 9 พ.ศ. 2568)',
            sources: [DataSources.laborProtection, DataSources.socialSecurityOffice],
          ),
          const Text(
            'ขอความช่วยเหลือ',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          for (final contact in helpContacts)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Text(
                '${contact.name} โทร ${contact.number}\n'
                '${contact.note}',
              ),
            ),
          const SizedBox(height: 4),
          Text(
            'ข้อมูลนี้สรุปเพื่อการเรียนรู้ ไม่ใช่คำปรึกษาทางกฎหมาย '
            'กรณีจริงควรปรึกษาหน่วยงานข้างต้น',
            style: TextStyle(
              fontSize: 12,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class _SituationsTab extends StatelessWidget {
  const _SituationsTab();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'เจอปัญหาแบบไหน?',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'เลือกสถานการณ์ แล้วดูว่ากฎหมายคุ้มครองอะไร และควรทำอะไรต่อ',
          style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant),
        ),
        const SizedBox(height: 16),
        for (final situation in laborSituations)
          Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 8,
              ),
              leading: EmojiIcon(situation.emoji),
              title: Text(
                situation.title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text(situation.subtitle),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => LaborSituationPage(
                      situation: situation,
                    ),
                  ),
                );
              },
            ),
          ),
        const LaborDisclaimer(),
      ],
    );
  }
}

class _RightsTab extends StatelessWidget {
  const _RightsTab();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'สิทธิที่ลูกจ้างทุกคนมี',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'ขั้นต่ำตามกฎหมาย บริษัทให้มากกว่านี้ได้ แต่ให้น้อยกว่าไม่ได้',
          style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant),
        ),
        const SizedBox(height: 16),
        for (final right in basicRights)
          Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  EmojiIcon(right.emoji, size: 22),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          right.title,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(right.detail),
                        const SizedBox(height: 6),
                        Text(
                          right.section,
                          style: TextStyle(
                            fontSize: 12,
                            color: Theme.of(context).colorScheme.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        const LaborDisclaimer(),
      ],
    );
  }
}

class _SeveranceTab extends StatefulWidget {
  const _SeveranceTab();

  @override
  State<_SeveranceTab> createState() => _SeveranceTabState();
}

class _SeveranceTabState extends State<_SeveranceTab> {
  final salaryController = TextEditingController();
  final yearsController = TextEditingController();
  final monthsController = TextEditingController();

  double? amount;
  int days = 0;

  void calculate() {
    final salary = double.tryParse(salaryController.text) ?? 0;
    final years = int.tryParse(yearsController.text) ?? 0;
    final months = int.tryParse(monthsController.text) ?? 0;

    if (salary <= 0 || (years <= 0 && months <= 0)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('กรุณากรอกเงินเดือนและอายุงานก่อน'),
        ),
      );
      return;
    }

    setState(() {
      days = SeveranceCalculator.severanceDays(
        SeveranceCalculator.serviceDays(
          years: years,
          months: months,
        ),
      );
      amount = SeveranceCalculator.calculate(
        monthlySalary: salary,
        years: years,
        months: months,
      );
    });
  }

  @override
  void dispose() {
    salaryController.dispose();
    yearsController.dispose();
    monthsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'คำนวณค่าชดเชย',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'กรณีถูกเลิกจ้างโดยไม่ได้ทำผิดตามมาตรา 119',
          style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant),
        ),
        const SizedBox(height: 20),
        TextField(
          controller: salaryController,
          keyboardType: const TextInputType.numberWithOptions(
            decimal: true,
          ),
          decoration: const InputDecoration(
            labelText: 'เงินเดือนล่าสุด',
            hintText: 'เช่น 25000',
            prefixIcon: Icon(Icons.payments),
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: yearsController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'อายุงาน (ปี)',
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: TextField(
                controller: monthsController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: '(เดือน)',
                  border: OutlineInputBorder(),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        SizedBox(
          width: double.infinity,
          child: FilledButton.icon(
            onPressed: calculate,
            icon: const Icon(Icons.calculate),
            label: Text(context.tr('คำนวณค่าชดเชย', 'Calculate severance')),
          ),
        ),
        if (amount != null) ...[
          const SizedBox(height: 24),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Text(
                    days == 0
                        ? 'ยังไม่มีสิทธิได้ค่าชดเชย'
                        : 'ได้ค่าชดเชย $days วันของค่าจ้าง',
                    style: const TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    formatBaht(amount!),
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                  if (days == 0) ...[
                    const SizedBox(height: 8),
                    Text(
                      'ต้องทำงานครบ 120 วันขึ้นไป',
                      style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
        const SizedBox(height: 24),
        const Text(
          'ตารางค่าชดเชย (มาตรา 118)',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Card(
          child: Column(
            children: [
              for (final row in SeveranceCalculator.table)
                ListTile(
                  dense: true,
                  title: Text(row[0]),
                  trailing: Text(
                    row[1],
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Text(
          '* ถ้านายจ้างไม่บอกกล่าวล่วงหน้า ยังมีสิทธิได้ '
          '"ค่าจ้างแทนการบอกกล่าวล่วงหน้า" เพิ่มอีก (มาตรา 17) '
          'ตัวเลขนี้เป็นการประมาณ โดยคิดค่าจ้างรายวัน = เงินเดือน ÷ 30',
          style: TextStyle(
            fontSize: 12,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
        const LaborDisclaimer(),
      ],
    );
  }
}
