import 'package:flutter/material.dart';
import '../../../shared/widgets/result_share.dart';
import '../../../shared/utils/input_checks.dart';
import '../../../shared/widgets/number_field.dart';
import '../../../core/i18n/app_language.dart';
import '../../../shared/utils/input_memory.dart';
import '../../../shared/widgets/source_note.dart';
import '../../../core/config/data_sources.dart';

import '../../../shared/utils/format.dart';

import '../../../core/storage/app_storage.dart';

import '../../social_security/domain/social_security_calculator.dart';
import '../../tax/domain/tax_calculator.dart';
import '../../tax/domain/tax_profile.dart';

class SalaryPage extends StatefulWidget {
  const SalaryPage({super.key});

  @override
  State<SalaryPage> createState() => _SalaryPageState();
}

class _SalaryPageState extends State<SalaryPage> {
  final salaryController = TextEditingController();
  final bonusController = TextEditingController();

  double salary = 0;
  double bonus = 0;

  double socialSecurity = 0;
  double annualIncome = 0;
  double annualTax = 0;
  double monthlyTax = 0;
  double netSalary = 0;

  Map<String, TextEditingController> get _memoryFields => {
        'salary': salaryController,
        'bonus': bonusController,
      };

  void calculate() {
    final monthlySalary =
        double.tryParse(
              salaryController.text,
            ) ??
            0;

    final annualBonus =
        double.tryParse(
              bonusController.text,
            ) ??
            0;

    if (monthlySalary <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            context.tr('กรุณากรอกเงินเดือนก่อน', 'Please enter your salary first'),
          ),
        ),
      );
      return;
    }

    final calculatedSocialSecurity =
        SocialSecurityCalculator.calculate(
      monthlySalary,
    );

    final calculatedAnnualIncome =
        (monthlySalary * 12) + annualBonus;

    final taxProfile = TaxProfile(
      taxYear: 2026,
      socialSecurityDeduction:
          calculatedSocialSecurity * 12,
    );

    final calculatedAnnualTax =
        TaxCalculator.calculateTax(
      annualIncome:
          calculatedAnnualIncome,
      profile: taxProfile,
    );

    final calculatedMonthlyTax =
        calculatedAnnualTax / 12;

    final calculatedNetSalary =
        monthlySalary -
        calculatedSocialSecurity -
        calculatedMonthlyTax;

    InputMemory.save('salary', _memoryFields);

    setState(() {
      salary = monthlySalary;
      bonus = annualBonus;

      socialSecurity =
          calculatedSocialSecurity;

      annualIncome =
          calculatedAnnualIncome;

      annualTax =
          calculatedAnnualTax;

      monthlyTax =
          calculatedMonthlyTax;

      netSalary =
          calculatedNetSalary;
    });
  }

  @override
  void initState() {
    super.initState();

    InputMemory.restore('salary', _memoryFields);

    // กรอกเงินเดือนจากโปรไฟล์ให้อัตโนมัติ
    final profile = AppStorage.profile.value;
    if (salaryController.text.isEmpty &&
        profile != null &&
        profile.monthlySalary > 0) {
      salaryController.text =
          profile.monthlySalary.toStringAsFixed(0);
    }
  }

  @override
  void dispose() {
    salaryController.dispose();
    bonusController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.tr('เงินเดือนสุทธิ', 'Net salary')),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: [
            const SourceNote(sources: [DataSources.revenueDepartment, DataSources.socialSecurityOffice]),
            Text(
              context.tr('เงินเดือนสุทธิ', 'Net salary'),
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              context.tr('ดูว่าเงินเดือนที่ได้รับจริงเหลือเท่าไร', 'See how much of your salary you actually take home'),
              style: TextStyle(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),

            const SizedBox(height: 24),

            _buildInput(
              controller:
                  salaryController,
              label:
                  context.tr('เงินเดือนต่อเดือน', 'Monthly salary'),
              hint:
                  context.tr('เช่น 30000', 'e.g. 30000'),
              icon:
                  Icons.payments,
              check: InputChecks.monthlySalary(context),
            ),

            const SizedBox(height: 16),

            _buildInput(
              controller:
                  bonusController,
              label:
                  context.tr('โบนัสต่อปี', 'Yearly bonus'),
              hint:
                  context.tr('ถ้าไม่มีให้ใส่ 0', 'Enter 0 if none'),
              icon:
                  Icons.card_giftcard,
            ),

            const SizedBox(height: 24),

            SizedBox(
              width: double.infinity,

              child: FilledButton.icon(
                onPressed: calculate,

                icon: const Icon(
                  Icons.calculate,
                ),

                label: Text(context.tr('คำนวณเงินเดือน', 'Calculate salary')),
              ),
            ),

            const SizedBox(height: 32),

            if (salary > 0)
              ResultShare(
                title: context.tr('เงินเดือนสุทธิ', 'Take-home pay'),
                children: [_buildResult()],
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildInput({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    InputCheck? check,
  }) {
    return NumberField(
      controller: controller,
      label: label,
      hint: hint,
      icon: icon,
      check: check,
    );
  }

  Widget _buildResult() {
    return Column(
      crossAxisAlignment:
          CrossAxisAlignment.start,

      children: [
        Text(
          context.tr('ผลการคำนวณ', 'Result'),
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 16),

        Card(
          child: Padding(
            padding:
                const EdgeInsets.all(20),

            child: Column(
              children: [
                _buildRow(
                  context.tr('เงินเดือน', 'Salary'),
                  salary,
                ),

                _buildRow(
                  context.tr('ประกันสังคม', 'Social security'),
                  socialSecurity,
                ),

                _buildRow(
                  context.tr('ภาษีต่อเดือน', 'Tax per month'),
                  monthlyTax,
                ),

                const Divider(
                  height: 32,
                ),

                _buildRow(
                  context.tr('เงินเดือนสุทธิ', 'Take-home pay'),
                  netSalary,
                  highlight: true,
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 16),

        Card(
          child: Padding(
            padding:
                const EdgeInsets.all(20),

            child: Column(
              children: [
                Align(
                  alignment:
                      Alignment.centerLeft,
                  child: Text(
                    context.tr('สรุปรายปี', 'Yearly summary'),
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                _buildRow(
                  context.tr('รายได้ทั้งปี', 'Annual income'),
                  annualIncome,
                ),

                _buildRow(
                  context.tr('ภาษีทั้งปี', 'Tax for the year'),
                  annualTax,
                ),

                _buildRow(
                  context.tr('โบนัส', 'Bonus'),
                  bonus,
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 16),
        const SizedBox(height: 16),

SizedBox(
  width: double.infinity,
  child: OutlinedButton.icon(
    onPressed: () {
      Navigator.pushNamed(
        context,
        '/tax',
        arguments: {
          'annualIncome': annualIncome,
          'socialSecurity':
              socialSecurity * 12,
        },
      );
    },
    icon: const Icon(
      Icons.receipt_long,
    ),
    label: Text(context.tr('วางแผนภาษีจากเงินเดือนนี้', 'Plan tax from this salary')),
  ),
),

const SizedBox(height: 12),

SizedBox(
  width: double.infinity,
  child: OutlinedButton.icon(
    onPressed: () {
      Navigator.pushNamed(
        context,
        '/financial-planning',
        arguments: netSalary,
      );
    },
    icon: const Icon(
      Icons.account_balance_wallet,
    ),
    label: Text(context.tr('วางแผนการเงินจากเงินเดือนนี้', 'Plan money from this salary')),
  ),
),
        Container(
          width: double.infinity,

          padding:
              const EdgeInsets.all(16),

          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primary
                .withValues(alpha: 0.08),

            borderRadius:
                BorderRadius.circular(16),
          ),

          child: Text(
            context.tr('เงินเดือนสุทธิเป็นค่าประมาณ '
            'จากข้อมูลที่กรอก '
            'ภาษีจริงอาจแตกต่างตามค่าลดหย่อน '
            'และเงื่อนไขส่วนบุคคล', 'Take-home pay is an estimate from what you entered. Your actual tax may differ depending on deductions and personal circumstances.'),
            textAlign:
                TextAlign.center,
          ),
        ),
      ],
    );
  }

  Widget _buildRow(
    String title,
    double amount, {
    bool highlight = false,
  }) {
    return Padding(
      padding:
          const EdgeInsets.symmetric(
        vertical: 8,
      ),

      child: SizedBox(
        width: double.infinity,
        child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 12,
        runSpacing: 2,
        children: [
          Text(
            title,

            style: TextStyle(
              fontSize:
                  highlight ? 18 : 16,

              fontWeight:
                  highlight
                      ? FontWeight.bold
                      : FontWeight.normal,
            ),
          ),

          Text(
            formatBaht(amount),

            style: TextStyle(
              fontSize:
                  highlight ? 18 : 16,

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