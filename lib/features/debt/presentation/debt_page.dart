import 'package:flutter/material.dart';
import '../../../core/i18n/app_language.dart';

import '../../../shared/utils/format.dart';

class DebtPage extends StatefulWidget {
  const DebtPage({super.key});

  @override
  State<DebtPage> createState() => _DebtPageState();
}

class _DebtPageState extends State<DebtPage> {
  final incomeController = TextEditingController();
  final debtController = TextEditingController();
  final paymentController = TextEditingController();

  double income = 0;
  double totalDebt = 0;
  double monthlyPayment = 0;
  double debtRatio = 0;

  void calculate() {
    final monthlyIncome =
        double.tryParse(incomeController.text) ?? 0;

    final debt =
        double.tryParse(debtController.text) ?? 0;

    final payment =
        double.tryParse(paymentController.text) ?? 0;

    if (monthlyIncome <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            context.tr('กรุณากรอกรายได้ต่อเดือนก่อน', 'Enter your monthly income first.'),
          ),
        ),
      );
      return;
    }

    if (debt < 0 || payment < 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            context.tr('กรุณาตรวจสอบข้อมูลหนี้อีกครั้ง', 'Please check your debt figures again.'),
          ),
        ),
      );
      return;
    }

    final ratio =
        (payment / monthlyIncome) * 100;

    setState(() {
      income = monthlyIncome;
      totalDebt = debt;
      monthlyPayment = payment;
      debtRatio = ratio;
    });
  }

  String getStatus() {
    if (debtRatio <= 30) {
      return context.tr('🟢 ภาระหนี้อยู่ในระดับที่ดี', '🟢 Your debt load is healthy');
    }

    if (debtRatio <= 50) {
      return context.tr('🟡 ควรระวังภาระหนี้', '🟡 Keep an eye on your debt load');
    }

    return context.tr('🔴 ภาระหนี้ค่อนข้างสูง', '🔴 Your debt load is quite high');
  }

  String getAdvice() {
    if (debtRatio <= 30) {
      return context.tr('คุณยังมีพื้นที่สำหรับการออมและการลงทุน ควรรักษาระดับหนี้ให้อยู่ในระดับนี้ต่อไป', 'You still have room to save and invest. Try to keep your debt at this level.');
    }

    if (debtRatio <= 50) {
      return context.tr('ควรระวังการสร้างหนี้เพิ่ม และพยายามลดหนี้ที่มีดอกเบี้ยสูงก่อน', 'Be careful about taking on more debt, and pay down high-interest debt first.');
    }

    return context.tr('ควรหลีกเลี่ยงการสร้างหนี้เพิ่ม และจัดลำดับความสำคัญในการชำระหนี้ โดยเฉพาะหนี้ดอกเบี้ยสูง', 'Avoid taking on more debt, and prioritize your repayments, starting with high-interest debt.');
  }

  @override
  void dispose() {
    incomeController.dispose();
    debtController.dispose();
    paymentController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.tr('เครดิตและหนี้', 'Credit & debt')),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            Text(
              context.tr('จัดการเครดิตและหนี้', 'Manage credit and debt'),
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              context.tr('ดูว่าภาระหนี้ของคุณเหมาะสมกับรายได้หรือไม่', 'Check whether your debt payments fit your income'),
              style: TextStyle(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),

            const SizedBox(height: 24),

            _buildInput(
              controller: incomeController,
              label: context.tr('รายได้ต่อเดือน', 'Monthly income'),
              hint: context.tr('เช่น 30000', 'e.g. 30000'),
              icon: Icons.payments,
            ),

            const SizedBox(height: 16),

            _buildInput(
              controller: debtController,
              label: context.tr('ยอดหนี้ทั้งหมด', 'Total debt'),
              hint: context.tr('เช่น 150000', 'e.g. 150000'),
              icon: Icons.account_balance,
            ),

            const SizedBox(height: 16),

            _buildInput(
              controller: paymentController,
              label: context.tr('ค่างวดหนี้ต่อเดือน', 'Monthly debt payments'),
              hint: context.tr('เช่น 5000', 'e.g. 5000'),
              icon: Icons.credit_card,
            ),

            const SizedBox(height: 24),

            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: calculate,
                icon: const Icon(
                  Icons.calculate,
                ),
                label: Text(context.tr('คำนวณภาระหนี้', 'Calculate debt ratio')),
              ),
            ),

            const SizedBox(height: 32),

            if (income > 0)
              _buildResult(),

            const SizedBox(height: 24),

            _buildGuide(),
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
        suffixText: context.tr('บาท', 'baht'),
        border: const OutlineInputBorder(),
      ),
    );
  }

  Widget _buildResult() {
    return Column(
      crossAxisAlignment:
          CrossAxisAlignment.start,
      children: [
        Text(
          context.tr('ผลการประเมิน', 'Result'),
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
                  context.tr('รายได้ต่อเดือน', 'Monthly income'),
                  income,
                ),
                _buildRow(
                  context.tr('ยอดหนี้ทั้งหมด', 'Total debt'),
                  totalDebt,
                ),
                _buildRow(
                  context.tr('ค่างวดต่อเดือน', 'Monthly payments'),
                  monthlyPayment,
                ),

                const Divider(
                  height: 32,
                ),

                Row(
                  mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                      context.tr('ภาระหนี้ต่อรายได้', 'Debt-to-income ratio'),
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    ),
                    Text(
                      '${debtRatio.toStringAsFixed(1)}%',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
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
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  getStatus(),
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 12),

                Text(
                  getAdvice(),
                  style: const TextStyle(
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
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
            Text(
              context.tr('สิ่งที่ควรรู้เรื่องหนี้', 'Things to know about debt'),
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 16),

            _TipItem(
              icon: Icons.percent,
              text:
                  context.tr('ควรดูอัตราดอกเบี้ยก่อนตัดสินใจสร้างหนี้', 'Check the interest rate before you take on debt'),
            ),

            _TipItem(
              icon: Icons.priority_high,
              text:
                  context.tr('หนี้ดอกเบี้ยสูงควรได้รับการจัดการก่อน', 'Deal with high-interest debt first'),
            ),

            _TipItem(
              icon: Icons.credit_score,
              text:
                  context.tr('ชำระหนี้ตรงเวลาเพื่อรักษาประวัติเครดิต', 'Pay on time to protect your credit history'),
            ),

            _TipItem(
              icon: Icons.warning_amber,
              text:
                  context.tr('ไม่ควรก่อหนี้ใหม่โดยไม่วางแผนการชำระ', 'Don\'t take on new debt without a plan to repay it'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRow(
    String title,
    double amount,
  ) {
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
              style: const TextStyle(
                fontSize: 15,
              ),
            ),
          ),
          Text(
            formatBaht(amount),
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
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