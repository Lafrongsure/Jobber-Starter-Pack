import 'package:flutter/material.dart';
import '../../../shared/widgets/result_share.dart';
import '../../../shared/utils/input_checks.dart';
import '../../../shared/widgets/field_help.dart';
import '../../../core/i18n/app_language.dart';

import '../../../core/config/data_sources.dart';
import '../../../core/config/thai_rates.dart';
import '../../../core/storage/app_storage.dart';
import '../../../shared/utils/format.dart';
import '../../../shared/utils/input_memory.dart';
import '../../../shared/widgets/number_field.dart';
import '../../../shared/widgets/source_note.dart';
import '../domain/unemployment_calculator.dart';
import '../../../core/theme/status_colors.dart';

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
        SnackBar(
          content: Text(context.tr('กรุณากรอกเงินเดือนและจำนวนเดือนที่ส่งประกันสังคม', 'Please enter your salary and months of contributions')),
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
          SourceNote(
            label: context.tr('ประกันสังคมมาตรา 33 ปี ${ThaiRates.taxYearBE}', 'Social security section 33, ${ThaiRates.taxYearBE - 543}'),
            sources: [DataSources.socialSecurityOffice],
          ),
          Text(
            context.tr('ลาออกหรือถูกเลิกจ้าง ได้เงินจากประกันสังคมเดือนละเท่าไร นานแค่ไหน', 'Resigned or laid off? See how much social security pays each month, and for how long.'),
            style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant),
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
            label: context.tr('เงินเดือนล่าสุด', 'Last salary'),
            check: InputChecks.monthlySalary(context),
            icon: Icons.payments,
          ),
          const SizedBox(height: 12),
          NumberField(
            controller: months,
            label: context.tr('ส่งประกันสังคมมาแล้ว (ใน 15 เดือนก่อนออก)', 'Months contributed (in the 15 months before leaving)'),
            check: InputChecks.contributionMonths(context),
            help: FieldHelp.contributionMonths,
            suffix: context.tr('เดือน', 'months'),
            icon: Icons.calendar_month,
          ),
          const SizedBox(height: 20),
          FilledButton.icon(
            onPressed: calculate,
            icon: const Icon(Icons.calculate),
            label: Text(context.tr('คำนวณ', 'Calculate')),
          ),
          if (r != null) ResultShare(
            title: context.tr('เงินทดแทนกรณีว่างงาน', 'Unemployment benefit'),
            children: [
            const SizedBox(height: 24),
            if (!r.eligible)
              InfoBox(
                context.tr('⚠️ ยังไม่มีสิทธิ ต้องส่งเงินสมทบอย่างน้อย '
                '${ThaiRates.unemploymentMinContributionMonths} เดือน '
                'ภายใน ${ThaiRates.unemploymentLookbackMonths} เดือนก่อนว่างงาน', '⚠️ Not eligible yet. You need at least ${ThaiRates.unemploymentMinContributionMonths} months of contributions within the ${ThaiRates.unemploymentLookbackMonths} months before leaving.'),
                color: Colors.orange,
              )
            else
              Card(
                color: Color.alphaBlend(Colors.green.withValues(alpha: 0.08), Theme.of(context).colorScheme.surface),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      Text(context.tr('ได้รับประมาณ', 'You get about')),
                      Text(
                        context.tr('${formatBaht(r.perMonth)}/เดือน', '${formatBaht(r.perMonth)}/month'),
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: context.goodColor,
                        ),
                      ),
                      const SizedBox(height: 12),
                      ResultRow(
                        context.tr('ฐานค่าจ้างที่ใช้คิด', 'Wage base used'),
                        formatBaht(r.wageBase),
                      ),
                      ResultRow(
                        context.tr('อัตรา', 'Rate'),
                        context.tr('${(r.rate * 100).round()}% ของค่าจ้าง', '${(r.rate * 100).round()}% of wage'),
                      ),
                      ResultRow(
                        context.tr('รับได้นานสุด', 'Paid for up to'),
                        context.tr('${r.maxDays} วัน (ประมาณ ${r.maxMonths.round()} เดือน)', '${r.maxDays} days (about ${r.maxMonths.round()} months)'),
                      ),
                      const Divider(),
                      ResultRow(
                        context.tr('รวมสูงสุด', 'Maximum total'),
                        formatBaht(r.total),
                        bold: true,
                      ),
                    ],
                  ),
                ),
              ),
          ]),
          const SizedBox(height: 16),
          InfoBox(
            context.tr('✅ สิ่งที่ต้องทำ\n'
            '1. ขึ้นทะเบียนว่างงานที่ e-service.doe.go.th ภายใน '
            '${ThaiRates.unemploymentRegisterWithinDays} วันหลังออกจากงาน '
            '(ช้ากว่านั้นจะไม่ได้เงินย้อนหลังส่วนที่เกิน)\n'
            '2. รายงานตัวออนไลน์ทุกเดือนตามนัด\n'
            '3. ต้องว่างงานติดต่อกันตั้งแต่ 8 วันขึ้นไป และพร้อมทำงานใหม่\n'
            '4. ถ้ายังไม่ได้งานใหม่ สมัครประกันสังคมมาตรา 39 ภายใน 6 เดือน เพื่อรักษาสิทธิ', 'What to do\n1. Register as unemployed at e-service.doe.go.th within ${ThaiRates.unemploymentRegisterWithinDays} days of leaving (register later and you lose the days in between).\n2. Report online every month as scheduled.\n3. You must be out of work for 8+ days in a row and ready to work.\n4. No new job yet? Apply for Section 39 within 6 months to keep your cover.'),
          ),
        ],
      ),
    );
  }
}
