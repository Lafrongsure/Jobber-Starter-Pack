import 'package:flutter/material.dart';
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
        SnackBar(
          content: Text(
            context.tr('กรุณากรอกเงินเดือนให้ครบก่อน', 'Fill in both salaries first.'),
          ),
        ),
      );
      return;
    }

    if (expected < current) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            context.tr('เงินเดือนที่ต้องการควรมากกว่าเงินเดือนปัจจุบัน', 'Your target salary should be higher than your current one.'),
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
      return context.tr('การเพิ่มเงินเดือนอยู่ในระดับค่อนข้างน้อย', 'That is a fairly small increase');
    }

    if (increasePercent <= 15) {
      return context.tr('🟢 เป็นช่วงที่สามารถใช้เป็นเป้าหมายในการต่อรองได้', '🟢 A reasonable target for a negotiation');
    }

    if (increasePercent <= 25) {
      return context.tr('🟡 เป็นเป้าหมายที่ค่อนข้างท้าทาย ควรมีเหตุผลสนับสนุน', '🟡 An ambitious target. Have reasons to back it up');
    }

    return context.tr('🔴 เงินเดือนที่ต้องการเพิ่มขึ้นค่อนข้างมาก ควรเตรียมผลงานและเหตุผลให้ชัดเจน', '🔴 That is a big jump. Prepare clear evidence of your work and your reasons');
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
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            Text(
              context.tr('ต่อรองเงินเดือน', 'Salary negotiation'),
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              context.tr('ประเมินเป้าหมายเงินเดือนและเตรียมตัวก่อนต่อรอง', 'Check your salary target and prepare before you negotiate'),
              style: TextStyle(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),

            const SizedBox(height: 24),

            _buildInput(
              controller:
                  currentSalaryController,
              label:
                  context.tr('เงินเดือนปัจจุบัน / เงินเดือนที่ได้รับข้อเสนอ', 'Current salary / offered salary'),
              hint:
                  context.tr('เช่น 25000', 'e.g. 25000'),
              icon:
                  Icons.payments,
            ),

            const SizedBox(height: 16),

            _buildInput(
              controller:
                  expectedSalaryController,
              label:
                  context.tr('เงินเดือนที่ต้องการ', 'Target salary'),
              hint:
                  context.tr('เช่น 28000', 'e.g. 28000'),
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
                  context.tr('เงินเดือนปัจจุบัน', 'Current salary'),
                  currentSalary,
                ),

                _buildRow(
                  context.tr('เงินเดือนที่ต้องการ', 'Target salary'),
                  expectedSalary,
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
                      context.tr('เพิ่มขึ้น', 'Increase'),
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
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
            Text(
              context.tr('เทคนิคต่อรองเงินเดือน', 'Negotiation tips'),
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 16),

            _TipItem(
              icon: Icons.analytics,
              text:
                  context.tr('ศึกษาช่วงเงินเดือนของตำแหน่งงานและประสบการณ์ที่เกี่ยวข้อง', 'Research the salary range for the role at your level of experience'),
            ),

            _TipItem(
              icon: Icons.star,
              text:
                  context.tr('อธิบายทักษะ ผลงาน หรือความสามารถที่ช่วยสร้างคุณค่าให้บริษัท', 'Explain the skills, results or strengths you bring to the company'),
            ),

            _TipItem(
              icon: Icons.chat,
              text:
                  context.tr('พูดเป็นช่วงเงินเดือนแทนการยึดติดกับตัวเลขเดียว', 'Talk in a salary range rather than fixing on one number'),
            ),

            _TipItem(
              icon: Icons.handshake,
              text:
                  context.tr('ต่อรองอย่างสุภาพและเปิดโอกาสให้พูดคุยเรื่องสวัสดิการเพิ่มเติม', 'Negotiate politely and leave room to discuss benefits too'),
            ),

            _TipItem(
              icon: Icons.warning_amber,
              text:
                  context.tr('อย่าเปรียบเทียบตัวเองกับเพื่อนร่วมงานโดยไม่มีข้อมูลสนับสนุน', 'Don\'t compare yourself with coworkers without data to back it up'),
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