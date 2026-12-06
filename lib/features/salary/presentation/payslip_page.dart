import 'package:flutter/material.dart';
import '../../../shared/widgets/thai_content_notice.dart';
import '../../../core/i18n/app_language.dart';

import '../../../shared/utils/format.dart';

class PayslipPage extends StatefulWidget {
  const PayslipPage({super.key});

  @override
  State<PayslipPage> createState() => _PayslipPageState();
}

class _PayslipPageState extends State<PayslipPage> {
  final salaryController = TextEditingController();
  final overtimeController = TextEditingController();
  final bonusController = TextEditingController();
  final socialSecurityController = TextEditingController();
  final taxController = TextEditingController();
  final otherDeductionController = TextEditingController();

  double salary = 0;
  double overtime = 0;
  double bonus = 0;

  double socialSecurity = 0;
  double tax = 0;
  double otherDeduction = 0;

  double totalIncome = 0;
  double totalDeduction = 0;
  double netSalary = 0;

  void calculate() {
    final baseSalary =
        double.tryParse(salaryController.text) ?? 0;

    final ot =
        double.tryParse(overtimeController.text) ?? 0;

    final bonusAmount =
        double.tryParse(bonusController.text) ?? 0;

    final ss =
        double.tryParse(socialSecurityController.text) ?? 0;

    final taxAmount =
        double.tryParse(taxController.text) ?? 0;

    final other =
        double.tryParse(otherDeductionController.text) ?? 0;

    if (baseSalary <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'กรุณากรอกเงินเดือนก่อน',
          ),
        ),
      );
      return;
    }

    if (ot < 0 ||
        bonusAmount < 0 ||
        ss < 0 ||
        taxAmount < 0 ||
        other < 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'กรุณาตรวจสอบจำนวนเงินอีกครั้ง',
          ),
        ),
      );
      return;
    }

    final income =
        baseSalary + ot + bonusAmount;

    final deduction =
        ss + taxAmount + other;

    final net =
        income - deduction;

    setState(() {
      salary = baseSalary;
      overtime = ot;
      bonus = bonusAmount;

      socialSecurity = ss;
      tax = taxAmount;
      otherDeduction = other;

      totalIncome = income;
      totalDeduction = deduction;
      netSalary = net;
    });
  }

  @override
  void dispose() {
    salaryController.dispose();
    overtimeController.dispose();
    bonusController.dispose();
    socialSecurityController.dispose();
    taxController.dispose();
    otherDeductionController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.tr('อ่านสลิปเงินเดือน', 'Read your payslip')),
        centerTitle: true,
      ),
      body: ThaiContentNotice(
        child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            const Text(
              'อ่านสลิปเงินเดือน',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              'กรอกข้อมูลจากสลิปเพื่อดูรายรับ รายการหัก และเงินเดือนสุทธิ',
              style: TextStyle(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),

            const SizedBox(height: 24),

            const Text(
              'รายรับ',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 16),

            _buildInput(
              controller: salaryController,
              label: 'เงินเดือนพื้นฐาน',
              hint: 'เช่น 25000',
              icon: Icons.payments,
            ),

            const SizedBox(height: 16),

            _buildInput(
              controller: overtimeController,
              label: 'ค่าล่วงเวลา (OT)',
              hint: 'เช่น 1500',
              icon: Icons.access_time,
            ),

            const SizedBox(height: 16),

            _buildInput(
              controller: bonusController,
              label: 'โบนัส / รายได้อื่น',
              hint: 'เช่น 3000',
              icon: Icons.card_giftcard,
            ),

            const SizedBox(height: 28),

            const Text(
              'รายการหัก',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 16),

            _buildInput(
              controller: socialSecurityController,
              label: 'ประกันสังคม',
              hint: 'เช่น 875',
              icon: Icons.health_and_safety,
            ),

            const SizedBox(height: 16),

            _buildInput(
              controller: taxController,
              label: 'ภาษีหัก ณ ที่จ่าย',
              hint: 'เช่น 500',
              icon: Icons.receipt_long,
            ),

            const SizedBox(height: 16),

            _buildInput(
              controller: otherDeductionController,
              label: 'รายการหักอื่น ๆ',
              hint: 'เช่น 200',
              icon: Icons.remove_circle_outline,
            ),

            const SizedBox(height: 24),

            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: calculate,
                icon: const Icon(
                  Icons.calculate,
                ),
                label: Text(context.tr('คำนวณเงินเดือนสุทธิ', 'Calculate net pay')),
              ),
            ),

            const SizedBox(height: 32),

            if (salary > 0)
              _buildResult(),

            const SizedBox(height: 24),

            _buildGuide(),
          ],
        ),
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
        suffixText: 'บาท',
        border: const OutlineInputBorder(),
      ),
    );
  }

  Widget _buildResult() {
    return Column(
      crossAxisAlignment:
          CrossAxisAlignment.start,
      children: [
        const Text(
          'สรุปจากสลิปเงินเดือน',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 16),

        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                _buildRow(
                  'เงินเดือนพื้นฐาน',
                  salary,
                ),

                _buildRow(
                  'ค่าล่วงเวลา (OT)',
                  overtime,
                ),

                _buildRow(
                  'โบนัส / รายได้อื่น',
                  bonus,
                ),

                const Divider(
                  height: 32,
                ),

                _buildRow(
                  'รายรับรวม',
                  totalIncome,
                  isImportant: true,
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 16),

        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                _buildRow(
                  'ประกันสังคม',
                  socialSecurity,
                ),

                _buildRow(
                  'ภาษีหัก ณ ที่จ่าย',
                  tax,
                ),

                _buildRow(
                  'รายการหักอื่น ๆ',
                  otherDeduction,
                ),

                const Divider(
                  height: 32,
                ),

                _buildRow(
                  'หักรวม',
                  totalDeduction,
                  isImportant: true,
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 16),

        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                const Text(
                  'เงินเดือนสุทธิ',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                Text(
                  formatBaht(netSalary),
                  style: const TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                Text(
                  'รายรับรวม ${formatNumber(totalIncome)} - รายการหัก ${formatNumber(totalDeduction)}',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildRow(
    String title,
    double amount, {
    bool isImportant = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(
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
                fontSize: 15,
                fontWeight: isImportant
                    ? FontWeight.bold
                    : FontWeight.normal,
              ),
            ),
          ),
          Text(
            formatBaht(amount),
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGuide() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            const Text(
              'สลิปเงินเดือนควรดูอะไรบ้าง?',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 16),

            _TipItem(
              icon: Icons.add_circle_outline,
              text:
                  'ตรวจสอบรายรับ เช่น เงินเดือน OT โบนัส และรายได้อื่น',
            ),

            _TipItem(
              icon: Icons.remove_circle_outline,
              text:
                  'ตรวจสอบรายการหัก เช่น ประกันสังคม ภาษี และรายการหักอื่น',
            ),

            _TipItem(
              icon: Icons.account_balance_wallet,
              text:
                  'ตรวจสอบว่าเงินเดือนสุทธิตรงกับจำนวนเงินที่ได้รับจริงหรือไม่',
            ),

            _TipItem(
              icon: Icons.warning_amber,
              text:
                  'หากพบรายการที่ไม่เข้าใจ ควรสอบถามฝ่าย HR หรือฝ่ายเงินเดือน',
            ),
          ],
        ),
      ),
    );
  }
}

class _TipItem extends StatelessWidget {
  final IconData icon;
  final String text;

  const _TipItem({
    required this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        bottom: 14,
      ),
      child: Row(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            size: 20,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(text),
          ),
        ],
      ),
    );
  }
}