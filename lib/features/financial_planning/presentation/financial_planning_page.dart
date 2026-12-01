import 'package:flutter/material.dart';
import '../../../core/i18n/app_language.dart';

import '../../../shared/utils/format.dart';

class FinancialPlanningPage extends StatefulWidget {
  const FinancialPlanningPage({super.key});

  @override
  State<FinancialPlanningPage> createState() =>
      _FinancialPlanningPageState();
}

class _FinancialPlanningPageState
    extends State<FinancialPlanningPage> {
  final salaryController = TextEditingController();
  bool _receivedSalary = false;
  double salary = 0;

  double essential = 0;
  double saving = 0;
  double investment = 0;
  double lifestyle = 0;

  void calculate() {
    final value =
        double.tryParse(salaryController.text) ?? 0;

    if (value <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'กรุณากรอกเงินเดือนก่อนค่ะ',
          ),
        ),
      );

      return;
    }

    setState(() {
      salary = value;

      essential = salary * 0.50;
      saving = salary * 0.20;
      investment = salary * 0.20;
      lifestyle = salary * 0.10;
    });
  }
  @override
void didChangeDependencies() {
  super.didChangeDependencies();

  if (_receivedSalary) {
    return;
  }

  final arguments =
      ModalRoute.of(context)?.settings.arguments;

  if (arguments is double && arguments > 0) {
    salaryController.text =
        arguments.toStringAsFixed(0);

    salary = arguments;
    essential = salary * 0.50;
    saving = salary * 0.20;
    investment = salary * 0.20;
    lifestyle = salary * 0.10;

    _receivedSalary = true;
  }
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
        title: Text(context.tr('การวางแผนการเงิน', 'Financial planning')),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: [
            const Text(
              'วางแผนเงินเดือนของคุณ 💰',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              'ลองดูว่าเงินเดือนของคุณควรแบ่งอย่างไร',
              style: TextStyle(
                color: Colors.grey.shade600,
              ),
            ),

            const SizedBox(height: 24),

            TextField(
              controller: salaryController,

              keyboardType:
                  const TextInputType.numberWithOptions(
                decimal: true,
              ),

              decoration:
                  const InputDecoration(
                labelText:
                    'เงินเดือนสุทธิ',
                hintText:
                    'เช่น 30000',
                prefixIcon:
                    Icon(Icons.payments),
                suffixText: 'บาท',
                border:
                    OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,

              child: FilledButton.icon(
                onPressed: calculate,

                icon: const Icon(
                  Icons.calculate,
                ),

                label: Text(context.tr('วางแผนการเงิน', 'Plan my money')),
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

  Widget _buildResult() {
    return Column(
      crossAxisAlignment:
          CrossAxisAlignment.start,

      children: [
        const Text(
          'แผนแบ่งเงินของคุณ',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 16),

        _BudgetCard(
          title: 'ค่าใช้จ่ายจำเป็น',
          percentage: '50%',
          amount: essential,
          icon: Icons.home,
        ),

        _BudgetCard(
          title: 'เงินออม',
          percentage: '20%',
          amount: saving,
          icon: Icons.savings,
        ),

        _BudgetCard(
          title: 'การลงทุน',
          percentage: '20%',
          amount: investment,
          icon: Icons.trending_up,
        ),

        _BudgetCard(
          title: 'ไลฟ์สไตล์',
          percentage: '10%',
          amount: lifestyle,
          icon: Icons.celebration,
        ),

        const SizedBox(height: 24),

        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),

            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,

              children: [
                const Text(
                  '💡 สิ่งที่ควรทำหลังเริ่มทำงาน',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight:
                        FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 16),

                _TipItem(
                  text:
                      'สร้างเงินสำรองฉุกเฉิน 3–6 เดือน',
                ),

                _TipItem(
                  text:
                      'จ่ายหนี้ดอกเบี้ยสูงก่อน',
                ),

                _TipItem(
                  text:
                      'ออมเงินอย่างสม่ำเสมอ',
                ),

                _TipItem(
                  text:
                      'ศึกษาการลงทุนก่อนลงทุนจริง',
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _BudgetCard extends StatelessWidget {
  final String title;
  final String percentage;
  final double amount;
  final IconData icon;

  const _BudgetCard({
    required this.title,
    required this.percentage,
    required this.amount,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(
        bottom: 12,
      ),

      child: Padding(
        padding: const EdgeInsets.all(18),

        child: Row(
          children: [
            Icon(
              icon,
              size: 34,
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
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 4),

                  Text(
                    percentage,
                    style: TextStyle(
                      color:
                          Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
            ),

            Text(
              formatBaht(amount),
              style: const TextStyle(
                fontSize: 17,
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

class _TipItem extends StatelessWidget {
  final String text;

  const _TipItem({
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:
          const EdgeInsets.only(bottom: 12),

      child: Row(
        crossAxisAlignment:
            CrossAxisAlignment.start,

        children: [
          const Icon(
            Icons.check_circle_outline,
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