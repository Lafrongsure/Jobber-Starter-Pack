import 'package:flutter/material.dart';
import '../../../shared/widgets/thai_content_notice.dart';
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
        const SnackBar(
          content: Text(
            'กรุณากรอกรายได้ต่อเดือนก่อน',
          ),
        ),
      );
      return;
    }

    if (debt < 0 || payment < 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'กรุณาตรวจสอบข้อมูลหนี้อีกครั้ง',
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
      return '🟢 ภาระหนี้อยู่ในระดับที่ดี';
    }

    if (debtRatio <= 50) {
      return '🟡 ควรระวังภาระหนี้';
    }

    return '🔴 ภาระหนี้ค่อนข้างสูง';
  }

  String getAdvice() {
    if (debtRatio <= 30) {
      return 'คุณยังมีพื้นที่สำหรับการออมและการลงทุน '
          'ควรรักษาระดับหนี้ให้อยู่ในระดับนี้ต่อไป';
    }

    if (debtRatio <= 50) {
      return 'ควรระวังการสร้างหนี้เพิ่ม '
          'และพยายามลดหนี้ที่มีดอกเบี้ยสูงก่อน';
    }

    return 'ควรหลีกเลี่ยงการสร้างหนี้เพิ่ม '
        'และจัดลำดับความสำคัญในการชำระหนี้ '
        'โดยเฉพาะหนี้ดอกเบี้ยสูง';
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
      body: ThaiContentNotice(
        child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            const Text(
              'จัดการเครดิตและหนี้',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              'ดูว่าภาระหนี้ของคุณเหมาะสมกับรายได้หรือไม่',
              style: TextStyle(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),

            const SizedBox(height: 24),

            _buildInput(
              controller: incomeController,
              label: 'รายได้ต่อเดือน',
              hint: 'เช่น 30000',
              icon: Icons.payments,
            ),

            const SizedBox(height: 16),

            _buildInput(
              controller: debtController,
              label: 'ยอดหนี้ทั้งหมด',
              hint: 'เช่น 150000',
              icon: Icons.account_balance,
            ),

            const SizedBox(height: 16),

            _buildInput(
              controller: paymentController,
              label: 'ค่างวดหนี้ต่อเดือน',
              hint: 'เช่น 5000',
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
          'ผลการประเมิน',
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
                  'รายได้ต่อเดือน',
                  income,
                ),
                _buildRow(
                  'ยอดหนี้ทั้งหมด',
                  totalDebt,
                ),
                _buildRow(
                  'ค่างวดต่อเดือน',
                  monthlyPayment,
                ),

                const Divider(
                  height: 32,
                ),

                Row(
                  mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'ภาระหนี้ต่อรายได้',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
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
            const Text(
              'สิ่งที่ควรรู้เรื่องหนี้',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 16),

            _TipItem(
              icon: Icons.percent,
              text:
                  'ควรดูอัตราดอกเบี้ยก่อนตัดสินใจสร้างหนี้',
            ),

            _TipItem(
              icon: Icons.priority_high,
              text:
                  'หนี้ดอกเบี้ยสูงควรได้รับการจัดการก่อน',
            ),

            _TipItem(
              icon: Icons.credit_score,
              text:
                  'ชำระหนี้ตรงเวลาเพื่อรักษาประวัติเครดิต',
            ),

            _TipItem(
              icon: Icons.warning_amber,
              text:
                  'ไม่ควรก่อหนี้ใหม่โดยไม่วางแผนการชำระ',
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