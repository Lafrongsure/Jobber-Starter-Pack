import 'package:flutter/material.dart';
import '../../../shared/utils/input_memory.dart';
import '../../../shared/widgets/source_note.dart';
import '../../../core/config/data_sources.dart';

import '../../../shared/utils/format.dart';

import '../../../shared/widgets/ask_ai_button.dart';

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
        const SnackBar(
          content: Text(
            'กรุณากรอกเงินเดือนก่อนค่ะ',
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
        title: const Text(
          'เงินเดือน',
        ),
        actions: const [AskAiButton(topic: 'salary')],
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: [
            const SourceNote(sources: [DataSources.revenueDepartment, DataSources.socialSecurityOffice]),
            const Text(
              'คำนวณเงินเดือน 💰',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              'ดูว่าเงินเดือนที่ได้รับจริงเหลือเท่าไร',
              style: TextStyle(
                color: Colors.grey.shade600,
              ),
            ),

            const SizedBox(height: 24),

            _buildInput(
              controller:
                  salaryController,
              label:
                  'เงินเดือนต่อเดือน',
              hint:
                  'เช่น 30000',
              icon:
                  Icons.payments,
            ),

            const SizedBox(height: 16),

            _buildInput(
              controller:
                  bonusController,
              label:
                  'โบนัสต่อปี',
              hint:
                  'ถ้าไม่มีให้ใส่ 0',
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

                label: const Text(
                  'คำนวณเงินเดือน',
                ),
              ),
            ),

            const SizedBox(height: 32),

            if (salary > 0)
              _buildResult(),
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
  }) {
    return TextField(
      controller: controller,

      keyboardType:
          const TextInputType.numberWithOptions(
        decimal: true,
      ),

      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: Icon(icon),

        border:
            const OutlineInputBorder(),
      ),
    );
  }

  Widget _buildResult() {
    return Column(
      crossAxisAlignment:
          CrossAxisAlignment.start,

      children: [
        const Text(
          'ผลการคำนวณ',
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
                  'เงินเดือน',
                  salary,
                ),

                _buildRow(
                  'ประกันสังคม',
                  socialSecurity,
                ),

                _buildRow(
                  'ภาษีต่อเดือน',
                  monthlyTax,
                ),

                const Divider(
                  height: 32,
                ),

                _buildRow(
                  'เงินเดือนสุทธิ',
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
                const Align(
                  alignment:
                      Alignment.centerLeft,
                  child: Text(
                    'สรุปรายปี',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                _buildRow(
                  'รายได้ทั้งปี',
                  annualIncome,
                ),

                _buildRow(
                  'ภาษีทั้งปี',
                  annualTax,
                ),

                _buildRow(
                  'โบนัส',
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
    label: const Text(
      'วางแผนภาษีจากเงินเดือนนี้',
    ),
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
    label: const Text(
      'วางแผนการเงินจากเงินเดือนนี้',
    ),
  ),
),
        Container(
          width: double.infinity,

          padding:
              const EdgeInsets.all(16),

          decoration: BoxDecoration(
            color: Colors.indigo
                .withValues(alpha: 0.08),

            borderRadius:
                BorderRadius.circular(16),
          ),

          child: const Text(
            '💡 เงินเดือนสุทธิเป็นค่าประมาณ '
            'จากข้อมูลที่กรอก '
            'ภาษีจริงอาจแตกต่างตามค่าลดหย่อน '
            'และเงื่อนไขส่วนบุคคล',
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

      child: Row(
        mainAxisAlignment:
            MainAxisAlignment.spaceBetween,

        children: [
          Expanded(
            child: Text(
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
          ),
          const SizedBox(width: 12),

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
    );
  }
}