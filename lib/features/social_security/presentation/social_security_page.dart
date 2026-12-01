import 'package:flutter/material.dart';
import '../../../core/i18n/app_language.dart';
import '../../../shared/utils/input_memory.dart';
import '../../../shared/widgets/source_note.dart';
import '../../../core/config/data_sources.dart';
import '../../../core/config/thai_rates.dart';

import '../../../shared/utils/format.dart';

import '../domain/social_security_calculator.dart';

class SocialSecurityPage extends StatefulWidget {
  const SocialSecurityPage({super.key});

  @override
  State<SocialSecurityPage> createState() =>
      _SocialSecurityPageState();
}

class _SocialSecurityPageState
    extends State<SocialSecurityPage> {
  final salaryController = TextEditingController();

  double employeeContribution = 0;
  double employerContribution = 0;

  @override
  void initState() {
    super.initState();
    InputMemory.restore('social_security', _memoryFields);
  }

  Map<String, TextEditingController> get _memoryFields => {
        'salary': salaryController,
      };

  void calculate() {
    final salary =
        double.tryParse(salaryController.text) ?? 0;

    if (salary <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'กรุณากรอกเงินเดือนก่อนค่ะ',
          ),
        ),
      );
      return;
    }

    final employee =
        SocialSecurityCalculator
            .calculateEmployeeContribution(
      salary,
    );

    final employer =
        SocialSecurityCalculator
            .calculateEmployerContribution(
      salary,
    );

    InputMemory.save('social_security', _memoryFields);

    setState(() {
      employeeContribution = employee;
      employerContribution = employer;
    });
  }

  @override
  void dispose() {
    salaryController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.tr('ประกันสังคม', 'Social security')),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            const SourceNote(
              label: 'ข้อมูลปี ${ThaiRates.taxYearBE}',
              sources: [DataSources.socialSecurityOffice],
            ),
            const Text(
              'ประกันสังคม 🏥',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              'ดูเงินสมทบและสิทธิประโยชน์ของคุณ',
              style: TextStyle(
                color: Colors.grey.shade600,
              ),
            ),

            const SizedBox(height: 24),

            TextField(
              controller: salaryController,
              keyboardType:
                  const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                labelText: 'เงินเดือนต่อเดือน',
                hintText: 'เช่น 30000',
                prefixIcon:
                    Icon(Icons.payments),
                border:
                    OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 24),

            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: calculate,
                icon: const Icon(
                  Icons.calculate,
                ),
                label: Text(context.tr('คำนวณ', 'Calculate')),
              ),
            ),

            const SizedBox(height: 12),

            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () =>
                    Navigator.pushNamed(context, '/sso-benefits'),
                icon: const Icon(Icons.local_hospital_outlined),
                label: Text(context.tr(
                  'สิทธิที่ใช้ได้: ทำฟัน ตรวจสุขภาพ เปลี่ยนโรงพยาบาล',
                  'Benefits: dental, health checks, hospital',
                )),
              ),
            ),

            const SizedBox(height: 32),

            if (employeeContribution > 0)
              Column(
                children: [
                  _ResultCard(
                    title: 'เงินสมทบของคุณ',
                    amount:
                        employeeContribution,
                    icon: Icons.person,
                  ),

                  const SizedBox(height: 12),

                  _ResultCard(
                    title: 'เงินสมทบนายจ้าง',
                    amount:
                        employerContribution,
                    icon: Icons.business,
                  ),

                  const SizedBox(height: 12),

                  _AnnualSummaryCard(),

                  const SizedBox(height: 24),

                  const _BenefitsCard(),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

class _ResultCard extends StatelessWidget {
  final String title;
  final double amount;
  final IconData icon;

  const _ResultCard({
    required this.title,
    required this.amount,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding:
            const EdgeInsets.all(20),
        child: Row(
          children: [
            Icon(
              icon,
              size: 36,
            ),

            const SizedBox(width: 16),

            Expanded(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                    ),
                  ),

                  const SizedBox(height: 4),

                  Text(
                    '${formatBaht(amount)}/เดือน',
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight:
                          FontWeight.bold,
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
}

class _AnnualSummaryCard
    extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final employeeAnnual =
        SocialSecurityCalculator
            .calculateAnnual(
      _getSalary(context),
    );

    final employerAnnual =
        SocialSecurityCalculator
            .calculateEmployerContribution(
          _getSalary(context),
        ) *
        12;

    return Card(
      child: Padding(
        padding:
            const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            const Text(
              'สรุปรายปี',
              style: TextStyle(
                fontSize: 18,
                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const SizedBox(height: 16),

            _AnnualRow(
              title:
                  'คุณจ่ายต่อปี',
              amount:
                  employeeAnnual,
            ),

            _AnnualRow(
              title:
                  'นายจ้างสมทบต่อปี',
              amount:
                  employerAnnual,
            ),
          ],
        ),
      ),
    );
  }

  double _getSalary(BuildContext context) {
    final state = context.findAncestorStateOfType<
        _SocialSecurityPageState>();

    return double.tryParse(
          state?.salaryController.text ?? '',
        ) ??
        0;
  }
}

class _AnnualRow
    extends StatelessWidget {
  final String title;
  final double amount;

  const _AnnualRow({
    required this.title,
    required this.amount,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:
          const EdgeInsets.symmetric(
        vertical: 6,
      ),
      child: Row(
        mainAxisAlignment:
            MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(title),
          ),
          const SizedBox(width: 12),
          Text(
            formatBaht(amount),
            style: const TextStyle(
              fontWeight:
                  FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

class _BenefitsCard
    extends StatelessWidget {
  const _BenefitsCard();

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding:
            const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            const Text(
              'สิทธิประโยชน์ที่ควรรู้',
              style: TextStyle(
                fontSize: 18,
                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const SizedBox(height: 16),

            const _BenefitItem(
              icon:
                  Icons.local_hospital,
              title:
                  'กรณีเจ็บป่วย',
            ),

            const _BenefitItem(
              icon: Icons.work_off,
              title:
                  'กรณีว่างงาน',
            ),

            const _BenefitItem(
              icon:
                  Icons.child_friendly,
              title:
                  'กรณีคลอดบุตร',
            ),

            const _BenefitItem(
              icon: Icons.elderly,
              title:
                  'กรณีชราภาพ',
            ),
          ],
        ),
      ),
    );
  }
}

class _BenefitItem
    extends StatelessWidget {
  final IconData icon;
  final String title;

  const _BenefitItem({
    required this.icon,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:
          const EdgeInsets.only(
        bottom: 12,
      ),
      child: Row(
        children: [
          Icon(icon),
          const SizedBox(width: 12),
          Text(title),
        ],
      ),
    );
  }
}