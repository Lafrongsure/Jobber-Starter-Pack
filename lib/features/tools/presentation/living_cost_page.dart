import 'package:flutter/material.dart';
import '../../../shared/widgets/result_share.dart';
import '../../../shared/utils/input_checks.dart';
import '../../../shared/widgets/field_help.dart';
import '../../../core/i18n/app_language.dart';
import '../../../shared/utils/input_memory.dart';

import '../../../core/storage/app_storage.dart';
import '../../../shared/utils/format.dart';
import '../../../shared/widgets/number_field.dart';
import '../../social_security/domain/social_security_calculator.dart';
import '../domain/cost_of_living.dart';
import '../../../core/theme/status_colors.dart';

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
        SnackBar(content: Text(context.tr('กรุณากรอกเงินที่ได้รับต่อเดือนก่อน', 'Please enter your monthly take-home pay first'))),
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
            context.tr('ตัวเลขค่าใช้จ่ายเป็นตัวอย่างคร่าว ๆ ของการอยู่หอในกรุงเทพฯ '
            'ปรับให้ตรงกับชีวิตจริงของคุณได้เลย', 'These costs are rough examples for renting a room in Bangkok. Adjust them to match your life.'),
            style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant),
          ),
          const SizedBox(height: 20),
          NumberField(
            controller: income,
            label: context.tr('เงินที่ได้รับจริงต่อเดือน (หลังหัก)', 'Monthly take-home pay (after deductions)'),
            check: InputChecks.takeHome(context),
            help: FieldHelp.takeHome,
            icon: Icons.payments,
          ),
          const SizedBox(height: 20),
          for (final item in livingExpenses) ...[
            NumberField(
              controller: expenseControllers[item.id]!,
              label: item.label,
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
          if (r != null) ResultShare(
            title: context.tr('ค่าครองชีพต่อเดือน', 'Monthly living costs'),
            children: [
            const SizedBox(height: 24),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    ResultRow(context.tr('รายได้สุทธิ', 'Net income'), formatBaht(r.netIncome)),
                    ResultRow(context.tr('ค่าใช้จ่ายรวม', 'Total expenses'), formatBaht(r.totalExpenses)),
                    const Divider(),
                    ResultRow(
                      r.leftover >= 0 ? context.tr('เหลือเก็บ', 'Left to save') : context.tr('ติดลบ', 'Shortfall'),
                      formatBaht(r.leftover),
                      bold: true,
                      color: r.leftover >= 0 ? context.goodColor : context.badColor,
                    ),
                    ResultRow(
                      context.tr('สัดส่วนเงินเก็บ', 'Savings rate'),
                      '${(r.savingRate * 100).round()}%',
                    ),
                    ResultRow(
                      context.tr('ค่าห้องเทียบรายได้', 'Rent vs income'),
                      '${(r.rentRatio * 100).round()}%',
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            InfoBox(_advice(r)),
          ]),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  String _advice(LivingCostResult r) {
    final tips = <String>[];

    if (r.leftover < 0) {
      tips.add(context.tr('ใช้จ่ายเกินรายได้ ลองลดค่าห้องหรือค่าใช้จ่ายที่ไม่จำเป็นก่อน', 'You are spending more than you earn. Try cutting rent or non-essential spending first.'));
    } else if (r.savingTooLow) {
      tips.add(context.tr('เหลือเก็บไม่ถึง 10% ลองตั้งเป้าเก็บก่อนใช้อย่างน้อย 10–20%', 'You save less than 10%. Aim to set aside at least 10–20% before spending.'));
    } else {
      tips.add(context.tr('เหลือเก็บ ${(r.savingRate * 100).round()}% ดีมาก! '
          'เริ่มจากเงินสำรองฉุกเฉิน 3–6 เดือน', 'You save ${(r.savingRate * 100).round()}%. Great! Start with an emergency fund of 3–6 months.'));
    }

    if (r.rentTooHigh) {
      tips.add(context.tr('ค่าห้องเกิน 30% ของรายได้ ลองหาห้องไกลขึ้นแต่ใกล้รถไฟฟ้า หรือหารูมเมท', 'Rent is over 30% of your income. Try a place further out near a train line, or find a roommate.'));
    }

    return tips.join('\n');
  }
}
