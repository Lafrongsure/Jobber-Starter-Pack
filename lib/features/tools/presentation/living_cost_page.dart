import 'package:flutter/material.dart';
import '../../../core/i18n/app_language.dart';
import '../../../shared/utils/input_memory.dart';

import '../../../core/storage/app_storage.dart';
import '../../../shared/utils/format.dart';
import '../../../shared/widgets/number_field.dart';
import '../../social_security/domain/social_security_calculator.dart';
import '../domain/cost_of_living.dart';

class LivingCostPage extends StatefulWidget {
  const LivingCostPage({super.key});

  @override
  State<LivingCostPage> createState() => _LivingCostPageState();
}

class _LivingCostPageState extends State<LivingCostPage> {
  final income = TextEditingController();
  final Map<String, TextEditingController> expenseControllers = {
    for (final item in livingExpenses)
      item.id: TextEditingController(
        text: item.defaultAmount > 0
            ? item.defaultAmount.toStringAsFixed(0)
            : '',
      ),
  };

  LivingCostResult? result;

  @override
  void initState() {
    super.initState();

    InputMemory.restore('living_cost', _memoryFields);

    // ประมาณเงินสุทธิจากโปรไฟล์ (หักประกันสังคม ยังไม่หักภาษี)
    final profile = AppStorage.profile.value;
    if (income.text.isEmpty &&
        profile != null &&
        profile.monthlySalary > 0) {
      final net = profile.monthlySalary -
          SocialSecurityCalculator.calculate(profile.monthlySalary);
      income.text = net.toStringAsFixed(0);
    }
  }

  @override
  void dispose() {
    income.dispose();
    for (final c in expenseControllers.values) {
      c.dispose();
    }
    super.dispose();
  }

  Map<String, TextEditingController> get _memoryFields => {
        'income': income,
        ...expenseControllers,
      };

  void calculate() {
    if (parseNumber(income.text) <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('กรุณากรอกเงินที่ได้รับต่อเดือนก่อนค่ะ')),
      );
      return;
    }

    FocusScope.of(context).unfocus();

    InputMemory.save('living_cost', _memoryFields);

    setState(() {
      result = CostOfLivingCalculator.calculate(
        netIncome: parseNumber(income.text),
        expenses: {
          for (final entry in expenseControllers.entries)
            entry.key: parseNumber(entry.value.text),
        },
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final r = result;

    return Scaffold(
      appBar: AppBar(
        title: Text(context.tr('ค่าครองชีพในเมือง', 'Cost of living')),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'ตัวเลขค่าใช้จ่ายเป็นตัวอย่างคร่าว ๆ ของการอยู่หอในกรุงเทพฯ '
            'ปรับให้ตรงกับชีวิตจริงของคุณได้เลย',
            style: TextStyle(color: Colors.grey.shade600),
          ),
          const SizedBox(height: 20),
          NumberField(
            controller: income,
            label: 'เงินที่ได้รับจริงต่อเดือน (หลังหัก)',
            icon: Icons.payments,
          ),
          const SizedBox(height: 20),
          for (final item in livingExpenses) ...[
            NumberField(
              controller: expenseControllers[item.id]!,
              label: '${item.emoji} ${item.label}',
              hint: item.hint.isEmpty ? null : item.hint,
            ),
            const SizedBox(height: 12),
          ],
          const SizedBox(height: 8),
          FilledButton.icon(
            onPressed: calculate,
            icon: const Icon(Icons.calculate),
            label: Text(context.tr('คำนวณ', 'Calculate')),
          ),
          if (r != null) ...[
            const SizedBox(height: 24),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    ResultRow('รายได้สุทธิ', formatBaht(r.netIncome)),
                    ResultRow('ค่าใช้จ่ายรวม', formatBaht(r.totalExpenses)),
                    const Divider(),
                    ResultRow(
                      r.leftover >= 0 ? 'เหลือเก็บ' : 'ติดลบ',
                      formatBaht(r.leftover),
                      bold: true,
                      color: r.leftover >= 0 ? Colors.green : Colors.red,
                    ),
                    ResultRow(
                      'สัดส่วนเงินเก็บ',
                      '${(r.savingRate * 100).round()}%',
                    ),
                    ResultRow(
                      'ค่าห้องเทียบรายได้',
                      '${(r.rentRatio * 100).round()}%',
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            InfoBox(_advice(r)),
          ],
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  String _advice(LivingCostResult r) {
    final tips = <String>[];

    if (r.leftover < 0) {
      tips.add('⚠️ ใช้จ่ายเกินรายได้ ลองลดค่าห้องหรือค่าใช้จ่ายที่ไม่จำเป็นก่อน');
    } else if (r.savingTooLow) {
      tips.add('⚠️ เหลือเก็บไม่ถึง 10% ลองตั้งเป้าเก็บก่อนใช้อย่างน้อย 10–20%');
    } else {
      tips.add('✅ เหลือเก็บ ${(r.savingRate * 100).round()}% ดีมาก! '
          'เริ่มจากเงินสำรองฉุกเฉิน 3–6 เดือน');
    }

    if (r.rentTooHigh) {
      tips.add('🏠 ค่าห้องเกิน 30% ของรายได้ ลองหาห้องไกลขึ้นแต่ใกล้รถไฟฟ้า หรือหารูมเมท');
    }

    return tips.join('\n');
  }
}
