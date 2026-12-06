import 'package:flutter/material.dart';
import '../../../shared/widgets/result_share.dart';
import '../../../shared/utils/input_checks.dart';
import '../../../shared/widgets/number_field.dart';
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
        SnackBar(
          content: Text(
            context.tr('กรุณากรอกเงินเดือนก่อน', 'Please enter your salary first'),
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
            SourceNote(
              label: context.tr('ข้อมูลปี ${ThaiRates.taxYearBE}', 'Data for ${ThaiRates.taxYearBE - 543}'),
              sources: [DataSources.socialSecurityOffice],
            ),
            Text(
              context.tr('ประกันสังคม', 'Social security'),
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              context.tr('ดูเงินสมทบและสิทธิประโยชน์ของคุณ', 'See your contributions and benefits'),
              style: TextStyle(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),

            const SizedBox(height: 24),

            NumberField(
              controller: salaryController,
              label: context.tr('เงินเดือนต่อเดือน', 'Monthly salary'),
              hint: context.tr('เช่น 30000', 'e.g. 30000'),
              icon: Icons.payments,
              check: InputChecks.monthlySalary(context),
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
              ResultShare(
                title: context.tr('ประกันสังคม', 'Social security'),
                children: [
                  _ResultCard(
                    title: context.tr('เงินสมทบของคุณ', 'Your contribution'),
                    amount:
                        employeeContribution,
                    icon: Icons.person,
                  ),

                  const SizedBox(height: 12),

                  _ResultCard(
                    title: context.tr('เงินสมทบนายจ้าง', 'Employer contribution'),
                    amount:
                        employerContribution,
                    icon: Icons.business,
                  ),

                  const SizedBox(height: 12),

                  _AnnualSummaryCard(),

                  const SizedBox(height: 24),

                  const ExcludeFromShare(child: _BenefitsCard()),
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
                    context.tr('${formatBaht(amount)}/เดือน', '${formatBaht(amount)}/month'),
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
            Text(
              context.tr('สรุปรายปี', 'Yearly summary'),
              style: TextStyle(
                fontSize: 18,
                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const SizedBox(height: 16),

            _AnnualRow(
              title:
                  context.tr('คุณจ่ายต่อปี', 'You pay per year'),
              amount:
                  employeeAnnual,
            ),

            _AnnualRow(
              title:
                  context.tr('นายจ้างสมทบต่อปี', 'Employer pays per year'),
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
      child: SizedBox(
        width: double.infinity,
        child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 12,
        runSpacing: 2,
        children: [
          Text(title),
          Text(
            formatBaht(amount),
            style: const TextStyle(
              fontWeight:
                  FontWeight.bold,
            ),
          ),
        ],
      ),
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
            Text(
              context.tr('สิทธิประโยชน์ที่ควรรู้', 'Benefits to know'),
              style: TextStyle(
                fontSize: 18,
                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const SizedBox(height: 16),

            _BenefitItem(
              icon:
                  Icons.local_hospital,
              title:
                  context.tr('กรณีเจ็บป่วย', 'Sickness'),
            ),

            _BenefitItem(
              icon: Icons.work_off,
              title:
                  context.tr('กรณีว่างงาน', 'Unemployment'),
            ),

            _BenefitItem(
              icon:
                  Icons.child_friendly,
              title:
                  context.tr('กรณีคลอดบุตร', 'Maternity'),
            ),

            _BenefitItem(
              icon: Icons.elderly,
              title:
                  context.tr('กรณีชราภาพ', 'Old age'),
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
          Expanded(child: Text(title)),
        ],
      ),
    );
  }
}