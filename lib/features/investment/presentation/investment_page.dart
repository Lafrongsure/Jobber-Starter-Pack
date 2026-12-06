import 'package:flutter/material.dart';
import '../../../shared/widgets/thai_content_notice.dart';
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

  void calculate() {
    final value =
        double.tryParse(investmentController.text) ?? 0;

    if (value <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('กรุณากรอกเงินที่ต้องการลงทุนก่อน'),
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
      body: ThaiContentNotice(
        child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'เริ่มต้นลงทุน',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              'วางแผนเงินลงทุนสำหรับอนาคต',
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
              decoration: const InputDecoration(
                labelText: 'เงินที่ต้องการลงทุนต่อเดือน',
                hintText: 'เช่น 3000',
                prefixIcon: Icon(
                  Icons.payments,
                ),
                suffixText: 'บาท',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              'ระดับความเสี่ยงที่รับได้',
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
              items: const [
                DropdownMenuItem(
                  value: 'ต่ำ',
                  child: Text('ต่ำ'),
                ),
                DropdownMenuItem(
                  value: 'ปานกลาง',
                  child: Text('ปานกลาง'),
                ),
                DropdownMenuItem(
                  value: 'สูง',
                  child: Text('สูง'),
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
      ),
    );
  }

  Widget _buildResult() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'ตัวอย่างผลลัพธ์',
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
                  'ลงทุนต่อเดือน',
                  monthlyInvestment,
                ),
                _buildRow(
                  'ลงทุนทั้งหมด 10 ปี',
                  monthlyInvestment * 120,
                ),

                const Divider(
                  height: 32,
                ),

                _buildRow(
                  'มูลค่าประมาณใน 10 ปี',
                  futureValue,
                  highlight: true,
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 12),

        Text(
          'ระดับความเสี่ยง: $riskLevel',
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 8),

        Text(
          'ตัวเลขนี้เป็นเพียงการประมาณโดยสมมติผลตอบแทนเฉลี่ย '
          '5% ต่อปี ผลตอบแทนจริงอาจสูงหรือต่ำกว่านี้',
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
            const Text(
              'สิ่งที่มือใหม่ควรรู้',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 16),

            _TipItem(
              icon: Icons.emergency,
              text: 'ควรมีเงินสำรองฉุกเฉินก่อนลงทุน',
            ),

            _TipItem(
              icon: Icons.calendar_month,
              text: 'ลงทุนอย่างสม่ำเสมอและมีวินัย',
            ),

            _TipItem(
              icon: Icons.pie_chart,
              text: 'กระจายการลงทุน ไม่ควรใส่เงินทั้งหมดไว้ที่เดียว',
            ),

            _TipItem(
              icon: Icons.warning_amber,
              text: 'การลงทุนมีความเสี่ยงและไม่มีผลตอบแทนที่การันตี',
            ),

            _TipItem(
              icon: Icons.menu_book,
              text: 'ศึกษาสินทรัพย์และความเสี่ยงก่อนลงทุนจริง',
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