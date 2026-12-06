import 'package:flutter/material.dart';
import '../../../shared/widgets/thai_content_notice.dart';
import '../../../core/i18n/app_language.dart';

import '../../../shared/utils/format.dart';

class SalaryNegotiationPage extends StatefulWidget {
  const SalaryNegotiationPage({super.key});

  @override
  State<SalaryNegotiationPage> createState() =>
      _SalaryNegotiationPageState();
}

class _SalaryNegotiationPageState
    extends State<SalaryNegotiationPage> {
  final currentSalaryController =
      TextEditingController();

  final expectedSalaryController =
      TextEditingController();

  double currentSalary = 0;
  double expectedSalary = 0;
  double increasePercent = 0;

  void calculate() {
    final current =
        double.tryParse(
              currentSalaryController.text,
            ) ??
            0;

    final expected =
        double.tryParse(
              expectedSalaryController.text,
            ) ??
            0;

    if (current <= 0 || expected <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'กรุณากรอกเงินเดือนให้ครบก่อน',
          ),
        ),
      );
      return;
    }

    if (expected < current) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'เงินเดือนที่ต้องการควรมากกว่าเงินเดือนปัจจุบัน',
          ),
        ),
      );
      return;
    }

    final percent =
        ((expected - current) / current) * 100;

    setState(() {
      currentSalary = current;
      expectedSalary = expected;
      increasePercent = percent;
    });
  }

  String getRecommendation() {
    if (increasePercent < 5) {
      return 'การเพิ่มเงินเดือนอยู่ในระดับค่อนข้างน้อย';
    }

    if (increasePercent <= 15) {
      return '🟢 เป็นช่วงที่สามารถใช้เป็นเป้าหมายในการต่อรองได้';
    }

    if (increasePercent <= 25) {
      return '🟡 เป็นเป้าหมายที่ค่อนข้างท้าทาย ควรมีเหตุผลสนับสนุน';
    }

    return '🔴 เงินเดือนที่ต้องการเพิ่มขึ้นค่อนข้างมาก '
        'ควรเตรียมผลงานและเหตุผลให้ชัดเจน';
  }

  @override
  void dispose() {
    currentSalaryController.dispose();
    expectedSalaryController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.tr('ต่อรองเงินเดือน', 'Salary negotiation')),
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
              'ต่อรองเงินเดือน',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              'ประเมินเป้าหมายเงินเดือนและเตรียมตัวก่อนต่อรอง',
              style: TextStyle(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),

            const SizedBox(height: 24),

            _buildInput(
              controller:
                  currentSalaryController,
              label:
                  'เงินเดือนปัจจุบัน / เงินเดือนที่ได้รับข้อเสนอ',
              hint:
                  'เช่น 25000',
              icon:
                  Icons.payments,
            ),

            const SizedBox(height: 16),

            _buildInput(
              controller:
                  expectedSalaryController,
              label:
                  'เงินเดือนที่ต้องการ',
              hint:
                  'เช่น 28000',
              icon:
                  Icons.trending_up,
            ),

            const SizedBox(height: 24),

            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: calculate,
                icon: const Icon(
                  Icons.calculate,
                ),
                label: Text(context.tr('ประเมินเงินเดือนที่ต้องการ', 'Estimate target salary')),
              ),
            ),

            const SizedBox(height: 32),

            if (currentSalary > 0)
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
                  'เงินเดือนปัจจุบัน',
                  currentSalary,
                ),

                _buildRow(
                  'เงินเดือนที่ต้องการ',
                  expectedSalary,
                ),

                const Divider(
                  height: 32,
                ),

                Row(
                  mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'เพิ่มขึ้น',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      '${increasePercent.toStringAsFixed(1)}%',
                      style: const TextStyle(
                        fontSize: 22,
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
            child: Text(
              getRecommendation(),
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                height: 1.5,
              ),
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
              'เทคนิคต่อรองเงินเดือน',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 16),

            _TipItem(
              icon: Icons.analytics,
              text:
                  'ศึกษาช่วงเงินเดือนของตำแหน่งงานและประสบการณ์ที่เกี่ยวข้อง',
            ),

            _TipItem(
              icon: Icons.star,
              text:
                  'อธิบายทักษะ ผลงาน หรือความสามารถที่ช่วยสร้างคุณค่าให้บริษัท',
            ),

            _TipItem(
              icon: Icons.chat,
              text:
                  'พูดเป็นช่วงเงินเดือนแทนการยึดติดกับตัวเลขเดียว',
            ),

            _TipItem(
              icon: Icons.handshake,
              text:
                  'ต่อรองอย่างสุภาพและเปิดโอกาสให้พูดคุยเรื่องสวัสดิการเพิ่มเติม',
            ),

            _TipItem(
              icon: Icons.warning_amber,
              text:
                  'อย่าเปรียบเทียบตัวเองกับเพื่อนร่วมงานโดยไม่มีข้อมูลสนับสนุน',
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