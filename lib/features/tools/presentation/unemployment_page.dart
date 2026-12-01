import 'package:flutter/material.dart';
import '../../../core/i18n/app_language.dart';

import '../../../core/config/data_sources.dart';
import '../../../core/config/thai_rates.dart';
import '../../../core/storage/app_storage.dart';
import '../../../shared/utils/format.dart';
import '../../../shared/utils/input_memory.dart';
import '../../../shared/widgets/number_field.dart';
import '../../../shared/widgets/source_note.dart';
import '../domain/unemployment_calculator.dart';

class UnemploymentPage extends StatefulWidget {
  const UnemploymentPage({super.key});

  @override
  State<UnemploymentPage> createState() => _UnemploymentPageState();
}

class _UnemploymentPageState extends State<UnemploymentPage> {
  final salary = TextEditingController();
  final months = TextEditingController();

  LeaveReason reason = LeaveReason.laidOff;
  UnemploymentResult? result;

  Map<String, TextEditingController> get _memoryFields => {
        'salary': salary,
        'months': months,
      };

  @override
  void initState() {
    super.initState();
    InputMemory.restore('unemployment', _memoryFields);

    final profile = AppStorage.profile.value;
    if (salary.text.isEmpty &&
        profile != null &&
        profile.monthlySalary > 0) {
      salary.text = profile.monthlySalary.toStringAsFixed(0);
    }
  }

  @override
  void dispose() {
    salary.dispose();
    months.dispose();
    super.dispose();
  }

  void calculate() {
    if (parseNumber(salary.text) <= 0 || parseNumber(months.text) <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('กรุณากรอกเงินเดือนและจำนวนเดือนที่ส่งประกันสังคมค่ะ'),
        ),
      );
      return;
    }

    FocusScope.of(context).unfocus();
    InputMemory.save('unemployment', _memoryFields);

    setState(() {
      result = UnemploymentCalculator.calculate(
        monthlySalary: parseNumber(salary.text),
        reason: reason,
        contributionMonths: parseNumber(months.text).round(),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final r = result;

    return Scaffold(
      appBar: AppBar(
        title: Text(context.tr('เงินทดแทนว่างงาน', 'Unemployment benefit')),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const SourceNote(
            label: 'ประกันสังคมมาตรา 33 ปี ${ThaiRates.taxYearBE}',
            sources: [DataSources.socialSecurityOffice],
          ),
          Text(
            'ลาออกหรือถูกเลิกจ้าง ได้เงินจากประกันสังคมเดือนละเท่าไร นานแค่ไหน',
            style: TextStyle(color: Colors.grey.shade600),
          ),
          const SizedBox(height: 16),
          SegmentedButton<LeaveReason>(
            segments: [
              for (final r in LeaveReason.values)
                ButtonSegment(value: r, label: Text(r.label)),
            ],
            selected: {reason},
            onSelectionChanged: (s) => setState(() {
              reason = s.first;
              result = null;
            }),
          ),
          const SizedBox(height: 16),
          NumberField(
            controller: salary,
            label: 'เงินเดือนล่าสุด',
            icon: Icons.payments,
          ),
          const SizedBox(height: 12),
          NumberField(
            controller: months,
            label: 'ส่งประกันสังคมมาแล้ว (ใน 15 เดือนก่อนออก)',
            suffix: 'เดือน',
            icon: Icons.calendar_month,
          ),
          const SizedBox(height: 20),
          FilledButton.icon(
            onPressed: calculate,
            icon: const Icon(Icons.calculate),
            label: Text(context.tr('คำนวณ', 'Calculate')),
          ),
          if (r != null) ...[
            const SizedBox(height: 24),
            if (!r.eligible)
              const InfoBox(
                '⚠️ ยังไม่มีสิทธิ ต้องส่งเงินสมทบอย่างน้อย '
                '${ThaiRates.unemploymentMinContributionMonths} เดือน '
                'ภายใน ${ThaiRates.unemploymentLookbackMonths} เดือนก่อนว่างงาน',
                color: Colors.orange,
              )
            else
              Card(
                color: Colors.green.withValues(alpha: 0.08),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      const Text('ได้รับประมาณ'),
                      Text(
                        '${formatBaht(r.perMonth)}/เดือน',
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
                      const SizedBox(height: 12),
                      ResultRow(
                        'ฐานค่าจ้างที่ใช้คิด',
                        formatBaht(r.wageBase),
                      ),
                      ResultRow(
                        'อัตรา',
                        '${(r.rate * 100).round()}% ของค่าจ้าง',
                      ),
                      ResultRow(
                        'รับได้นานสุด',
                        '${r.maxDays} วัน (ประมาณ ${r.maxMonths.round()} เดือน)',
                      ),
                      const Divider(),
                      ResultRow(
                        'รวมสูงสุด',
                        formatBaht(r.total),
                        bold: true,
                      ),
                    ],
                  ),
                ),
              ),
          ],
          const SizedBox(height: 16),
          const InfoBox(
            '✅ สิ่งที่ต้องทำ\n'
            '1. ขึ้นทะเบียนว่างงานที่ e-service.doe.go.th ภายใน '
            '${ThaiRates.unemploymentRegisterWithinDays} วันหลังออกจากงาน '
            '(ช้ากว่านั้นจะไม่ได้เงินย้อนหลังส่วนที่เกิน)\n'
            '2. รายงานตัวออนไลน์ทุกเดือนตามนัด\n'
            '3. ต้องว่างงานติดต่อกันตั้งแต่ 8 วันขึ้นไป และพร้อมทำงานใหม่\n'
            '4. ถ้ายังไม่ได้งานใหม่ สมัครประกันสังคมมาตรา 39 ภายใน 6 เดือน เพื่อรักษาสิทธิ',
          ),
        ],
      ),
    );
  }
}
