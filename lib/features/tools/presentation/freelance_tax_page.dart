import 'package:flutter/material.dart';
import '../../../shared/widgets/result_share.dart';
import '../../../shared/utils/input_checks.dart';
import '../../../shared/widgets/field_help.dart';
import '../../../core/i18n/app_language.dart';
import '../../../shared/utils/input_memory.dart';
import '../../../shared/widgets/source_note.dart';
import '../../../core/config/data_sources.dart';

import '../../../shared/utils/format.dart';
import '../../../shared/widgets/number_field.dart';
import '../domain/freelance_tax_calculator.dart';
import '../../../core/theme/status_colors.dart';

class FreelanceTaxPage extends StatefulWidget {
  const FreelanceTaxPage({super.key});

  @override
  State<FreelanceTaxPage> createState() => _FreelanceTaxPageState();
}

class _FreelanceTaxPageState extends State<FreelanceTaxPage> {
  final freelance = TextEditingController();
  final salary = TextEditingController();
  final withheld = TextEditingController();
  final socialSecurity = TextEditingController();
  final deductions = TextEditingController();

  FreelanceTaxResult? result;

  @override
  void dispose() {
    for (final c in [freelance, salary, withheld, socialSecurity, deductions]) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    InputMemory.restore('freelance_tax', _memoryFields);
  }

  Map<String, TextEditingController> get _memoryFields => {
        'freelance': freelance,
        'salary': salary,
        'withheld': withheld,
        'socialSecurity': socialSecurity,
        'deductions': deductions,
      };

  void calculate() {
    if (parseNumber(freelance.text) <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.tr('กรุณากรอกรายได้ฟรีแลนซ์ทั้งปีก่อน', 'Please enter your yearly freelance income first'))),
      );
      return;
    }

    FocusScope.of(context).unfocus();

    InputMemory.save('freelance_tax', _memoryFields);

    setState(() {
      result = FreelanceTaxCalculator.calculate(
        freelanceIncome: parseNumber(freelance.text),
        salaryIncome: parseNumber(salary.text),
        socialSecurity: parseNumber(socialSecurity.text),
        otherDeductions: parseNumber(deductions.text),
        // ไม่กรอก = ถือว่าถูกหัก 3% ทุกงาน
        withheld: withheld.text.trim().isEmpty
            ? null
            : parseNumber(withheld.text),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final r = result;

    return Scaffold(
      appBar: AppBar(
        title: Text(context.tr('ภาษีฟรีแลนซ์', 'Freelance tax')),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const SourceNote(sources: [DataSources.revenueDepartment]),
          Text(
            context.tr('ผู้ว่าจ้างมักหักภาษี ณ ที่จ่าย 3% ไว้ก่อน '
            'ตอนยื่นภาษีจะรู้ว่าต้องจ่ายเพิ่มหรือได้เงินคืน', 'Clients usually withhold 3% tax. When you file, you find out whether you pay more or get a refund.'),
            style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant),
          ),
          const SizedBox(height: 20),
          NumberField(
            controller: freelance,
            label: context.tr('รายได้ฟรีแลนซ์ทั้งปี', 'Yearly freelance income'),
            hint: context.tr('รวมทุกงานก่อนถูกหัก', 'All jobs, before withholding'),
            icon: Icons.work_outline,
          ),
          const SizedBox(height: 12),
          NumberField(
            controller: withheld,
            label: context.tr('ภาษีที่ถูกหัก ณ ที่จ่ายรวม', 'Total tax withheld'),
            check: InputChecks.withholding(context, () => parseNumber(freelance.text)),
            help: FieldHelp.withholdingTax,
            hint: context.tr('ไม่กรอก = คิด 3% ให้อัตโนมัติ', 'Leave blank to assume 3%'),
            icon: Icons.receipt,
          ),
          const SizedBox(height: 12),
          NumberField(
            controller: salary,
            label: context.tr('เงินเดือนทั้งปี (ถ้ามีงานประจำด้วย)', 'Yearly salary (if you also have a job)'),
            icon: Icons.payments,
          ),
          const SizedBox(height: 12),
          NumberField(
            controller: socialSecurity,
            label: context.tr('ประกันสังคมที่จ่ายทั้งปี', 'Social security paid this year'),
            check: InputChecks.socialSecurityYear(context),
            help: FieldHelp.socialSecurityYear,
            icon: Icons.health_and_safety,
          ),
          const SizedBox(height: 12),
          NumberField(
            controller: deductions,
            label: context.tr('ค่าลดหย่อนอื่น ๆ', 'Other deductions'),
            help: FieldHelp.otherDeductions,
            hint: context.tr('ไม่ต้องรวมลดหย่อนส่วนตัว 60,000', 'Do not include the 60,000 personal allowance'),
            icon: Icons.savings_outlined,
          ),
          const SizedBox(height: 20),
          FilledButton.icon(
            onPressed: calculate,
            icon: const Icon(Icons.calculate),
            label: Text(context.tr('คำนวณ', 'Calculate')),
          ),
          if (r != null) ResultShare(
            title: context.tr('ภาษีฟรีแลนซ์', 'Freelance tax'),
            children: [
            const SizedBox(height: 24),
            Card(
              color: (r.isRefund ? Colors.green : Colors.orange)
                  .withValues(alpha: 0.1),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Text(
                      r.isRefund
                          ? context.tr('ได้เงินคืน', 'Refund due')
                          : (r.balance == 0
                              ? context.tr('พอดี ไม่ต้องจ่ายเพิ่ม', 'Exactly right, nothing more to pay')
                              : context.tr('ต้องจ่ายเพิ่ม', 'Tax to pay')),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      formatBaht(r.balance.abs()),
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: r.isRefund ? context.goodColor : context.warnColor,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    ResultRow(context.tr('รายได้รวม', 'Total income'), formatBaht(r.totalIncome)),
                    ResultRow(context.tr('หักค่าใช้จ่าย 50%', '50% expense deduction'), formatBaht(r.expenses)),
                    ResultRow(context.tr('เงินได้สุทธิ', 'Taxable income'), formatBaht(r.taxableIncome)),
                    const Divider(),
                    ResultRow(context.tr('ภาษีที่ต้องเสียจริง', 'Actual tax due'), formatBaht(r.tax)),
                    ResultRow(context.tr('ถูกหัก ณ ที่จ่ายไปแล้ว', 'Already withheld'), formatBaht(r.withheld)),
                  ],
                ),
              ),
            ),
          ]),
          const SizedBox(height: 16),
          InfoBox(
            context.tr('💡 คิดเป็นเงินได้ประเภท 40(2) (ค่าจ้างทำงาน ค่าบริการ) ซึ่งหักค่าใช้จ่ายได้ 50% '
            'รวมกับเงินเดือนไม่เกิน 100,000 บาท\n'
            'งานบางประเภทอาจเป็นเงินได้ 40(8) ที่หักค่าใช้จ่ายต่างออกไป\n'
            'ฟรีแลนซ์ยื่นแบบ ภ.ง.ด.90 และต้องเก็บหนังสือ 50 ทวิ จากผู้ว่าจ้างทุกงาน '
            'ถ้าได้คืน สรรพากรจะโอนเข้าบัญชีพร้อมเพย์ที่ผูกเลขบัตรประชาชน', 'Treated as 40(2) income (fees for work or services), which allows a 50% expense deduction, capped at 100,000 baht together with salary.\nSome work may count as 40(8) income with different expense rules.\nFreelancers file PND 90 and need a 50 Tawi from every client. Refunds go to the PromptPay account linked to your ID number.'),
          ),
        ],
      ),
    );
  }
}
