import 'package:flutter/material.dart';
import '../../../shared/widgets/result_share.dart';
import '../../../shared/utils/input_checks.dart';
import '../../../shared/widgets/field_help.dart';
import '../../../core/i18n/app_language.dart';
import '../../../shared/utils/input_memory.dart';
import '../../../shared/widgets/source_note.dart';
import '../../../core/config/data_sources.dart';

import '../../../core/storage/app_storage.dart';
import '../../../shared/utils/format.dart';
import '../../../shared/widgets/number_field.dart';
import '../domain/ot_calculator.dart';

class OtPage extends StatefulWidget {
  const OtPage({super.key});

  @override
  State<OtPage> createState() => _OtPageState();
}

class _OtPageState extends State<OtPage> {
  final salary = TextEditingController();
  final hoursPerDay = TextEditingController(text: '8');
  final weekdayOt = TextEditingController();
  final holidayWork = TextEditingController();
  final holidayOt = TextEditingController();

  OtResult? result;

  @override
  void initState() {
    super.initState();

    InputMemory.restore('ot', _memoryFields);
    final profile = AppStorage.profile.value;
    if (salary.text.isEmpty &&
        profile != null &&
        profile.monthlySalary > 0) {
      salary.text = profile.monthlySalary.toStringAsFixed(0);
    }
  }

  @override
  void dispose() {
    for (final c in [salary, hoursPerDay, weekdayOt, holidayWork, holidayOt]) {
      c.dispose();
    }
    super.dispose();
  }

  Map<String, TextEditingController> get _memoryFields => {
        'salary': salary,
        'hoursPerDay': hoursPerDay,
        'weekdayOt': weekdayOt,
        'holidayWork': holidayWork,
        'holidayOt': holidayOt,
      };

  void calculate() {
    if (parseNumber(salary.text) <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.tr('กรุณากรอกเงินเดือนก่อน', 'Please enter your salary first'))),
      );
      return;
    }

    FocusScope.of(context).unfocus();

    InputMemory.save('ot', _memoryFields);

    setState(() {
      result = OtCalculator.calculate(
        monthlySalary: parseNumber(salary.text),
        hoursPerDay: parseNumber(hoursPerDay.text) > 0
            ? parseNumber(hoursPerDay.text)
            : 8,
        weekdayOtHours: parseNumber(weekdayOt.text),
        holidayWorkHours: parseNumber(holidayWork.text),
        holidayOtHours: parseNumber(holidayOt.text),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final r = result;

    return Scaffold(
      appBar: AppBar(
        title: Text(context.tr('คำนวณค่า OT', 'OT calculator')),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SourceNote(label: context.tr('พ.ร.บ.คุ้มครองแรงงาน มาตรา 61–63', 'Labour Protection Act, sections 61–63'), sources: [DataSources.laborProtection]),
          NumberField(
            controller: salary,
            label: context.tr('เงินเดือน', 'Salary'),
            check: InputChecks.monthlySalary(context),
            hint: context.tr('เช่น 25000', 'e.g. 25000'),
            icon: Icons.payments,
          ),
          const SizedBox(height: 12),
          NumberField(
            controller: hoursPerDay,
            label: context.tr('ชั่วโมงทำงานปกติต่อวัน', 'Normal working hours per day'),
            check: InputChecks.workHoursPerDay(context),
            help: FieldHelp.workHours,
            icon: Icons.schedule,
            suffix: context.tr('ชม.', 'hrs'),
          ),
          const SizedBox(height: 20),
          Text(
            context.tr('ชั่วโมงที่ทำเพิ่มในเดือนนี้', 'Extra hours this month'),
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          NumberField(
            controller: weekdayOt,
            label: context.tr('OT หลังเลิกงาน (วันทำงาน) × 1.5', 'OT on a workday × 1.5'),
            check: InputChecks.otHoursPerMonth(context),
            suffix: context.tr('ชม.', 'hrs'),
          ),
          const SizedBox(height: 12),
          NumberField(
            controller: holidayWork,
            label: context.tr('ทำงานในวันหยุด (เวลาปกติ) +1 เท่า', 'Holiday work (normal hours) +1×'),
            check: InputChecks.otHoursPerMonth(context),
            suffix: context.tr('ชม.', 'hrs'),
          ),
          const SizedBox(height: 12),
          NumberField(
            controller: holidayOt,
            label: context.tr('OT ในวันหยุด (เกินเวลาปกติ) × 3', 'OT on a holiday × 3'),
            check: InputChecks.otHoursPerMonth(context),
            suffix: context.tr('ชม.', 'hrs'),
          ),
          const SizedBox(height: 20),
          FilledButton.icon(
            onPressed: calculate,
            icon: const Icon(Icons.calculate),
            label: Text(context.tr('คำนวณ', 'Calculate')),
          ),
          if (r != null) ResultShare(
            title: context.tr('ค่า OT', 'Overtime pay'),
            children: [
            const SizedBox(height: 24),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    ResultRow(
                      context.tr('ค่าจ้างต่อชั่วโมง', 'Hourly wage'),
                      context.tr('${r.hourlyWage.toStringAsFixed(2)} บาท', '${r.hourlyWage.toStringAsFixed(2)} baht'),
                    ),
                    const Divider(),
                    ResultRow(context.tr('OT วันทำงาน', 'Workday OT'), formatBaht(r.weekdayOt)),
                    ResultRow(context.tr('ทำงานในวันหยุด', 'Holiday work'), formatBaht(r.holidayWork)),
                    ResultRow(context.tr('OT ในวันหยุด', 'Holiday OT'), formatBaht(r.holidayOt)),
                    const Divider(),
                    ResultRow(
                      context.tr('ควรได้เพิ่มรวม', 'Extra pay due'),
                      formatBaht(r.total),
                      bold: true,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ],
                ),
              ),
            ),
          ]),
          const SizedBox(height: 16),
          InfoBox(
            context.tr('💡 ลูกจ้างรายเดือน ค่าจ้างต่อชั่วโมง = เงินเดือน ÷ 30 ÷ ชั่วโมงทำงานต่อวัน\n'
            'อัตราขั้นต่ำตามมาตรา 61–63: OT วันทำงาน 1.5 เท่า, '
            'ทำงานในวันหยุดได้เพิ่ม 1 เท่า (รายเดือน), OT วันหยุด 3 เท่า\n'
            'การทำ OT ต้องได้รับความยินยอมจากลูกจ้าง และบางตำแหน่ง (เช่น ผู้บริหาร) อาจไม่มีสิทธิ', '💡 For monthly staff, hourly wage = salary ÷ 30 ÷ hours per day.\nMinimum rates under sections 61–63: workday OT 1.5×, holiday work +1× (monthly staff), holiday OT 3×.\nOT needs your consent, and some roles (such as executives) may not be entitled.'),
          ),
        ],
      ),
    );
  }
}
