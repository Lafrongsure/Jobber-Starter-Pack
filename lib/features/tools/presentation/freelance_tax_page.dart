import 'package:flutter/material.dart';
import '../../../core/i18n/app_language.dart';
import '../../../shared/utils/input_memory.dart';
import '../../../shared/widgets/source_note.dart';
import '../../../core/config/data_sources.dart';

import '../../../shared/utils/format.dart';
import '../../../shared/widgets/number_field.dart';
import '../domain/freelance_tax_calculator.dart';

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
        const SnackBar(content: Text('กรุณากรอกรายได้ฟรีแลนซ์ทั้งปีก่อนค่ะ')),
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
            'ผู้ว่าจ้างมักหักภาษี ณ ที่จ่าย 3% ไว้ก่อน '
            'ตอนยื่นภาษีจะรู้ว่าต้องจ่ายเพิ่มหรือได้เงินคืน',
            style: TextStyle(color: Colors.grey.shade600),
          ),
          const SizedBox(height: 20),
          NumberField(
            controller: freelance,
            label: 'รายได้ฟรีแลนซ์ทั้งปี',
            hint: 'รวมทุกงานก่อนถูกหัก',
            icon: Icons.work_outline,
          ),
          const SizedBox(height: 12),
          NumberField(
            controller: withheld,
            label: 'ภาษีที่ถูกหัก ณ ที่จ่ายรวม',
            hint: 'ไม่กรอก = คิด 3% ให้อัตโนมัติ',
            icon: Icons.receipt,
          ),
          const SizedBox(height: 12),
          NumberField(
            controller: salary,
            label: 'เงินเดือนทั้งปี (ถ้ามีงานประจำด้วย)',
            icon: Icons.payments,
          ),
          const SizedBox(height: 12),
          NumberField(
            controller: socialSecurity,
            label: 'ประกันสังคมที่จ่ายทั้งปี',
            icon: Icons.health_and_safety,
          ),
          const SizedBox(height: 12),
          NumberField(
            controller: deductions,
            label: 'ค่าลดหย่อนอื่น ๆ',
            hint: 'ไม่ต้องรวมลดหย่อนส่วนตัว 60,000',
            icon: Icons.savings_outlined,
          ),
          const SizedBox(height: 20),
          FilledButton.icon(
            onPressed: calculate,
            icon: const Icon(Icons.calculate),
            label: Text(context.tr('คำนวณ', 'Calculate')),
          ),
          if (r != null) ...[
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
                          ? 'ได้เงินคืน 🎉'
                          : (r.balance == 0
                              ? 'พอดี ไม่ต้องจ่ายเพิ่ม'
                              : 'ต้องจ่ายเพิ่ม'),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      formatBaht(r.balance.abs()),
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: r.isRefund ? Colors.green : Colors.deepOrange,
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
                    ResultRow('รายได้รวม', formatBaht(r.totalIncome)),
                    ResultRow('หักค่าใช้จ่าย 50%', formatBaht(r.expenses)),
                    ResultRow('เงินได้สุทธิ', formatBaht(r.taxableIncome)),
                    const Divider(),
                    ResultRow('ภาษีที่ต้องเสียจริง', formatBaht(r.tax)),
                    ResultRow('ถูกหัก ณ ที่จ่ายไปแล้ว', formatBaht(r.withheld)),
                  ],
                ),
              ),
            ),
          ],
          const SizedBox(height: 16),
          const InfoBox(
            '💡 คิดเป็นเงินได้ประเภท 40(2) (ค่าจ้างทำงาน ค่าบริการ) ซึ่งหักค่าใช้จ่ายได้ 50% '
            'รวมกับเงินเดือนไม่เกิน 100,000 บาท\n'
            'งานบางประเภทอาจเป็นเงินได้ 40(8) ที่หักค่าใช้จ่ายต่างออกไป\n'
            'ฟรีแลนซ์ยื่นแบบ ภ.ง.ด.90 และต้องเก็บหนังสือ 50 ทวิ จากผู้ว่าจ้างทุกงาน '
            'ถ้าได้คืน สรรพากรจะโอนเข้าบัญชีพร้อมเพย์ที่ผูกเลขบัตรประชาชน',
          ),
        ],
      ),
    );
  }
}
