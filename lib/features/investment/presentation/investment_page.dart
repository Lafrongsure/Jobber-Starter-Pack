import 'package:flutter/material.dart';
import '../../../core/i18n/app_language.dart';

import '../../../shared/utils/format.dart';

class InvestmentPage extends StatefulWidget {
  const InvestmentPage({super.key});

  @override
  State<InvestmentPage> createState() => _InvestmentPageState();
}

class _InvestmentPageState extends State<InvestmentPage> {
  final investmentController = TextEditingController();

  double monthlyInvestment = 0;
  double futureValue = 0;

  String riskLevel = 'ปานกลาง';

  /// ค่า riskLevel เก็บเป็นภาษาไทย (ใช้เป็นค่าใน dropdown) แปลงไว้แสดงในโหมดอังกฤษ
  String get _riskLevelEn => switch (riskLevel) {
        'ต่ำ' => 'Low',
        'สูง' => 'High',
        _ => 'Medium',
      };

  void calculate() {
    final value =
        double.tryParse(investmentController.text) ?? 0;

    if (value <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(context.tr('กรุณากรอกเงินที่ต้องการลงทุนก่อน', 'Enter how much you want to invest first.')),
        ),
      );
      return;
    }

    // ตัวอย่างการประมาณมูลค่าในอนาคต
    // สมมติผลตอบแทนเฉลี่ย 5% ต่อปี
    const annualReturn = 0.05;
    const years = 10;

    final monthlyRate = annualReturn / 12;
    const months = years * 12;

    final calculatedFutureValue =
        value *
        ((pow(1 + monthlyRate, months) - 1) /
            monthlyRate);

    setState(() {
      monthlyInvestment = value;
      futureValue = calculatedFutureValue;
    });
  }

  double pow(double base, int exponent) {
    double result = 1;

    for (int i = 0; i < exponent; i++) {
      result *= base;
    }

    return result;
  }

  @override
  void dispose() {
    investmentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.tr('เริ่มต้นลงทุน', 'Start investing')),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.tr('เริ่มต้นลงทุน', 'Start investing'),
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              context.tr('วางแผนเงินลงทุนสำหรับอนาคต', 'Plan your monthly investing for the future'),
              style: TextStyle(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),

            const SizedBox(height: 24),

            TextField(
              controller: investmentController,
              keyboardType:
                  const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: InputDecoration(
                labelText: context.tr('เงินที่ต้องการลงทุนต่อเดือน', 'Amount to invest per month'),
                hintText: context.tr('เช่น 3000', 'e.g. 3000'),
                prefixIcon: Icon(
                  Icons.payments,
                ),
                suffixText: context.tr('บาท', 'baht'),
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            Text(
              context.tr('ระดับความเสี่ยงที่รับได้', 'Risk you can accept'),
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            DropdownButtonFormField<String>(
              initialValue: riskLevel,
              decoration: const InputDecoration(
                prefixIcon: Icon(
                  Icons.speed,
                ),
                border: OutlineInputBorder(),
              ),
              items: [
                DropdownMenuItem(
                  value: 'ต่ำ',
                  child: Text(context.tr('ต่ำ', 'Low')),
                ),
                DropdownMenuItem(
                  value: 'ปานกลาง',
                  child: Text(context.tr('ปานกลาง', 'Medium')),
                ),
                DropdownMenuItem(
                  value: 'สูง',
                  child: Text(context.tr('สูง', 'High')),
                ),
              ],
              onChanged: (value) {
                if (value == null) return;

                setState(() {
                  riskLevel = value;
                });
              },
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: calculate,
                icon: const Icon(
                  Icons.calculate,
                ),
                label: Text(context.tr('คำนวณการลงทุน', 'Calculate')),
              ),
            ),

            const SizedBox(height: 32),

            if (monthlyInvestment > 0)
              _buildResult(),

            const SizedBox(height: 24),

            _buildInvestmentGuide(),
          ],
        ),
      ),
    );
  }

  Widget _buildResult() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.tr('ตัวอย่างผลลัพธ์', 'Example result'),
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
                  context.tr('ลงทุนต่อเดือน', 'Invested per month'),
                  monthlyInvestment,
                ),
                _buildRow(
                  context.tr('ลงทุนทั้งหมด 10 ปี', 'Total invested over 10 years'),
                  monthlyInvestment * 120,
                ),

                const Divider(
                  height: 32,
                ),

                _buildRow(
                  context.tr('มูลค่าประมาณใน 10 ปี', 'Estimated value after 10 years'),
                  futureValue,
                  highlight: true,
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 12),

        Text(
          context.tr('ระดับความเสี่ยง: $riskLevel', 'Risk level: $_riskLevelEn'),
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 8),

        Text(
          context.tr('ตัวเลขนี้เป็นเพียงการประมาณโดยสมมติผลตอบแทนเฉลี่ย 5% ต่อปี ผลตอบแทนจริงอาจสูงหรือต่ำกว่านี้', 'This is only an estimate, assuming an average return of 5% a year. Real returns can be higher or lower.'),
          style: TextStyle(
            fontSize: 13,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }

  Widget _buildInvestmentGuide() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            Text(
              context.tr('สิ่งที่มือใหม่ควรรู้', 'What beginners should know'),
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 16),

            _TipItem(
              icon: Icons.emergency,
              text: context.tr('ควรมีเงินสำรองฉุกเฉินก่อนลงทุน', 'Build an emergency fund before you invest'),
            ),

            _TipItem(
              icon: Icons.calendar_month,
              text: context.tr('ลงทุนอย่างสม่ำเสมอและมีวินัย', 'Invest regularly and stay disciplined'),
            ),

            _TipItem(
              icon: Icons.pie_chart,
              text: context.tr('กระจายการลงทุน ไม่ควรใส่เงินทั้งหมดไว้ที่เดียว', 'Spread your money out. Don\'t put it all in one place'),
            ),

            _TipItem(
              icon: Icons.warning_amber,
              text: context.tr('การลงทุนมีความเสี่ยงและไม่มีผลตอบแทนที่การันตี', 'Investing carries risk, and returns are never guaranteed'),
            ),

            _TipItem(
              icon: Icons.menu_book,
              text: context.tr('ศึกษาสินทรัพย์และความเสี่ยงก่อนลงทุนจริง', 'Learn about an asset and its risks before investing real money'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRow(
    String title,
    double amount, {
    bool highlight = false,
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
                fontSize: highlight ? 17 : 15,
                fontWeight: highlight
                    ? FontWeight.bold
                    : FontWeight.normal,
              ),
            ),
          ),
          Text(
            formatBaht(amount),
            style: TextStyle(
              fontSize: highlight ? 17 : 15,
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