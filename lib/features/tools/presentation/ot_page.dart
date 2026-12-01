import 'package:flutter/material.dart';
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
        const SnackBar(content: Text('กรุณากรอกเงินเดือนก่อนค่ะ')),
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
          const SourceNote(label: 'พ.ร.บ.คุ้มครองแรงงาน มาตรา 61–63', sources: [DataSources.laborProtection]),
          NumberField(
            controller: salary,
            label: 'เงินเดือน',
            hint: 'เช่น 25000',
            icon: Icons.payments,
          ),
          const SizedBox(height: 12),
          NumberField(
            controller: hoursPerDay,
            label: 'ชั่วโมงทำงานปกติต่อวัน',
            icon: Icons.schedule,
            suffix: 'ชม.',
          ),
          const SizedBox(height: 20),
          const Text(
            'ชั่วโมงที่ทำเพิ่มในเดือนนี้',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          NumberField(
            controller: weekdayOt,
            label: 'OT หลังเลิกงาน (วันทำงาน) × 1.5',
            suffix: 'ชม.',
          ),
          const SizedBox(height: 12),
          NumberField(
            controller: holidayWork,
            label: 'ทำงานในวันหยุด (เวลาปกติ) +1 เท่า',
            suffix: 'ชม.',
          ),
          const SizedBox(height: 12),
          NumberField(
            controller: holidayOt,
            label: 'OT ในวันหยุด (เกินเวลาปกติ) × 3',
            suffix: 'ชม.',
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
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    ResultRow(
                      'ค่าจ้างต่อชั่วโมง',
                      '${r.hourlyWage.toStringAsFixed(2)} บาท',
                    ),
                    const Divider(),
                    ResultRow('OT วันทำงาน', formatBaht(r.weekdayOt)),
                    ResultRow('ทำงานในวันหยุด', formatBaht(r.holidayWork)),
                    ResultRow('OT ในวันหยุด', formatBaht(r.holidayOt)),
                    const Divider(),
                    ResultRow(
                      'ควรได้เพิ่มรวม',
                      formatBaht(r.total),
                      bold: true,
                      color: Colors.indigo,
                    ),
                  ],
                ),
              ),
            ),
          ],
          const SizedBox(height: 16),
          const InfoBox(
            '💡 ลูกจ้างรายเดือน ค่าจ้างต่อชั่วโมง = เงินเดือน ÷ 30 ÷ ชั่วโมงทำงานต่อวัน\n'
            'อัตราขั้นต่ำตามมาตรา 61–63: OT วันทำงาน 1.5 เท่า, '
            'ทำงานในวันหยุดได้เพิ่ม 1 เท่า (รายเดือน), OT วันหยุด 3 เท่า\n'
            'การทำ OT ต้องได้รับความยินยอมจากลูกจ้าง และบางตำแหน่ง (เช่น ผู้บริหาร) อาจไม่มีสิทธิ',
          ),
        ],
      ),
    );
  }
}
