import 'package:flutter/material.dart';
import '../../../shared/utils/input_memory.dart';
import '../../../shared/widgets/source_note.dart';
import '../../../core/config/data_sources.dart';

import '../../../shared/widgets/ask_ai_button.dart';

import '../../social_security/domain/social_security_calculator.dart';
import '../domain/tax_deduction_planner.dart';

class TaxDeductionPage extends StatefulWidget {
  /// รายได้ทั้งปี (ส่งมาจากหน้าภาษีได้)
  final double? annualIncome;

  const TaxDeductionPage({
    super.key,
    this.annualIncome,
  });

  @override
  State<TaxDeductionPage> createState() =>
      _TaxDeductionPageState();
}

class _TaxDeductionPageState extends State<TaxDeductionPage> {
  final incomeController = TextEditingController();
  final lifeController = TextEditingController();
  final healthController = TextEditingController();
  final parentsHealthController = TextEditingController();
  final pvdController = TextEditingController();
  final rmfController = TextEditingController();
  final thaiEsgController = TextEditingController();
  final homeLoanController = TextEditingController();

  int parents = 0;
  DeductionResult? result;

  @override
  void initState() {
    super.initState();

    InputMemory.restore('tax_deduction', _memoryFields);

    if (widget.annualIncome != null && widget.annualIncome! > 0) {
      incomeController.text =
          widget.annualIncome!.toStringAsFixed(0);
    }
  }

  @override
  void dispose() {
    for (final controller in [
      incomeController,
      lifeController,
      healthController,
      parentsHealthController,
      pvdController,
      rmfController,
      thaiEsgController,
      homeLoanController,
    ]) {
      controller.dispose();
    }
    super.dispose();
  }

  double _read(TextEditingController controller) {
    return double.tryParse(controller.text.replaceAll(',', '')) ?? 0;
  }

  /// ประกันสังคมทั้งปี คิดจากรายได้เฉลี่ยต่อเดือน
  double get estimatedSocialSecurity {
    final income = _read(incomeController);

    if (income <= 0) return 0;

    return SocialSecurityCalculator.calculateAnnual(income / 12);
  }

  Map<String, TextEditingController> get _memoryFields => {
        'income': incomeController,
        'life': lifeController,
        'health': healthController,
        'parentsHealth': parentsHealthController,
        'pvd': pvdController,
        'rmf': rmfController,
        'thaiEsg': thaiEsgController,
        'homeLoan': homeLoanController,
      };

  void calculate() {
    final income = _read(incomeController);

    if (income <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('กรุณากรอกรายได้ทั้งปีก่อนค่ะ'),
        ),
      );
      return;
    }

    FocusScope.of(context).unfocus();

    InputMemory.save('tax_deduction', _memoryFields);

    setState(() {
      result = TaxDeductionPlanner.plan(
        DeductionInput(
          annualIncome: income,
          socialSecurity: estimatedSocialSecurity,
          parents: parents,
          lifeInsurance: _read(lifeController),
          healthInsurance: _read(healthController),
          parentsHealthInsurance: _read(parentsHealthController),
          providentFund: _read(pvdController),
          rmf: _read(rmfController),
          thaiEsg: _read(thaiEsgController),
          homeLoanInterest: _read(homeLoanController),
        ),
      );
    });
  }

  String _baht(double value) {
    final fixed = value.round().toString();
    final buffer = StringBuffer();

    for (var i = 0; i < fixed.length; i++) {
      final fromEnd = fixed.length - i;
      buffer.write(fixed[i]);
      if (fromEnd > 1 && fromEnd % 3 == 1 && fixed[i] != '-') {
        buffer.write(',');
      }
    }

    return '${buffer.toString()} บาท';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('วางแผนลดหย่อนภาษี'),
        actions: const [AskAiButton(topic: 'tax')],
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const SourceNote(sources: [DataSources.revenueDepartment]),
          const Text(
            'ลดหย่อนแล้วประหยัดเท่าไร? 🧮',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'กรอกเฉพาะรายการที่มี ช่องไหนไม่มีปล่อยว่างได้',
            style: TextStyle(color: Colors.grey.shade600),
          ),
          const SizedBox(height: 20),
          _input(
            incomeController,
            'รายได้ทั้งปี (เงินเดือน × 12 + โบนัส)',
            'เช่น 420000',
            Icons.payments,
          ),
          const SizedBox(height: 4),
          Text(
            'ลดหย่อนส่วนตัว 60,000 และประกันสังคมคิดให้อัตโนมัติ',
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey.shade600,
            ),
          ),
          _section('👨‍👩‍👧 ครอบครัว'),
          Row(
            children: [
              const Expanded(
                child: Text(
                  'เลี้ยงดูพ่อแม่ (อายุ 60+ รายได้ไม่เกิน 30,000/ปี)',
                ),
              ),
              IconButton(
                onPressed: parents > 0
                    ? () => setState(() => parents--)
                    : null,
                icon: const Icon(Icons.remove_circle_outline),
              ),
              Text(
                '$parents',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              IconButton(
                onPressed: parents < TaxDeductionPlanner.maxParents
                    ? () => setState(() => parents++)
                    : null,
                icon: const Icon(Icons.add_circle_outline),
              ),
            ],
          ),
          _section('🛡️ ประกัน'),
          _input(lifeController, 'เบี้ยประกันชีวิต', 'ไม่เกิน 100,000',
              Icons.favorite_outline),
          const SizedBox(height: 12),
          _input(healthController, 'เบี้ยประกันสุขภาพตัวเอง',
              'ไม่เกิน 25,000', Icons.local_hospital_outlined),
          const SizedBox(height: 12),
          _input(parentsHealthController, 'เบี้ยประกันสุขภาพพ่อแม่',
              'ไม่เกิน 15,000', Icons.elderly),
          _section('📈 กองทุน'),
          _input(pvdController, 'เงินสะสมกองทุนสำรองเลี้ยงชีพ (ส่วนของเรา)',
              'ดูในสลิปเงินเดือน', Icons.savings_outlined),
          const SizedBox(height: 12),
          _input(rmfController, 'RMF', 'ไม่เกิน 30% ของรายได้',
              Icons.trending_up),
          const SizedBox(height: 12),
          _input(thaiEsgController, 'Thai ESG', 'ไม่เกิน 30% ของรายได้',
              Icons.eco_outlined),
          _section('🏠 อื่น ๆ'),
          _input(homeLoanController, 'ดอกเบี้ยเงินกู้ซื้อบ้าน',
              'ไม่เกิน 100,000', Icons.home_outlined),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: calculate,
              icon: const Icon(Icons.calculate),
              label: const Text('คำนวณ'),
            ),
          ),
          if (result != null) ..._buildResult(result!),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  List<Widget> _buildResult(DeductionResult r) {
    return [
      const SizedBox(height: 28),
      Card(
        color: Colors.green.withValues(alpha: 0.08),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const Text('ประหยัดภาษีได้'),
              const SizedBox(height: 4),
              Text(
                _baht(r.saved),
                style: const TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
              ),
              const SizedBox(height: 12),
              _row('ภาษีก่อนลดหย่อนเพิ่ม', _baht(r.taxBefore)),
              _row('ภาษีหลังลดหย่อน', _baht(r.taxAfter), bold: true),
            ],
          ),
        ),
      ),
      const SizedBox(height: 16),
      const Text(
        'รายการลดหย่อนที่ใช้ได้',
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
      const SizedBox(height: 8),
      Card(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 8,
          ),
          child: Column(
            children: [
              for (final line in r.lines)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _row(line.label, _baht(line.allowed)),
                      if (line.isCapped)
                        Text(
                          '⚠️ กรอก ${_baht(line.claimed)} '
                          'แต่ใช้สิทธิได้แค่นี้ (${line.rule})',
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.deepOrange,
                          ),
                        ),
                    ],
                  ),
                ),
              const Divider(),
              _row('รวมลดหย่อน', _baht(r.totalDeductions), bold: true),
              _row('เงินได้สุทธิ', _baht(r.taxableAfter)),
            ],
          ),
        ),
      ),
      const SizedBox(height: 16),
      _insight(r),
      const SizedBox(height: 16),
      Text(
        'ตัวเลขเป็นการประมาณจากสิทธิลดหย่อนหลัก ปีภาษี 2569 '
        'บางปีมีมาตรการพิเศษเพิ่ม (เช่น Easy E-Receipt) '
        'ตรวจสอบสิทธิล่าสุดที่กรมสรรพากร (rd.go.th) '
        'ข้อมูลนี้ไม่ใช่คำแนะนำการลงทุน',
        style: TextStyle(
          fontSize: 12,
          color: Colors.grey.shade700,
        ),
      ),
    ];
  }

  Widget _insight(DeductionResult r) {
    final List<String> points;

    if (r.taxBefore <= 0) {
      points = [
        'รายได้ระดับนี้ยังไม่ต้องเสียภาษี จึงไม่จำเป็นต้องซื้อประกันหรือกองทุนเพื่อลดหย่อน',
        'ช่วงนี้เน้นเก็บเงินสำรองฉุกเฉิน 3–6 เดือนของค่าใช้จ่ายก่อน',
        'แต่ยังต้องยื่นแบบภาษี (ภ.ง.ด.90/91) ถ้ารายได้ทั้งปีถึงเกณฑ์ เพื่อขอคืนภาษีที่ถูกหักไว้',
      ];
    } else {
      final per1000 = (r.marginalRate * 1000).round();
      final rate = (r.marginalRate * 100).round();

      points = [
        if (r.taxAfter > 0)
          'ตอนนี้อยู่ขั้นภาษี $rate% ทุก 1,000 บาทที่ลดหย่อนเพิ่ม ประหยัดภาษีได้ประมาณ $per1000 บาท',
        if (r.taxAfter <= 0)
          'ลดหย่อนจนไม่ต้องเสียภาษีแล้ว ลดหย่อนเพิ่มอีกจะไม่ช่วยประหยัดภาษี',
        if (r.taxAfter > 0 && r.rmfRoom > 0)
          'ยังซื้อ RMF เพื่อลดหย่อนได้อีก ${_baht(r.rmfRoom)} (ต้องถือ 5 ปีขึ้นไปและจนอายุ 55)',
        if (r.taxAfter > 0 && r.thaiEsgRoom > 0)
          'ยังซื้อ Thai ESG ได้อีก ${_baht(r.thaiEsgRoom)} (ต้องถือ 5 ปี)',
        'ซื้อประกันหรือกองทุนเพราะเหมาะกับเป้าหมายและรับความเสี่ยงได้ ไม่ใช่เพื่อลดภาษีอย่างเดียว',
      ];
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.indigo.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '💡 สรุปสำหรับคุณ',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          for (final point in points)
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Text('• $point'),
            ),
        ],
      ),
    );
  }

  Widget _section(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 24, bottom: 12),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _input(
    TextEditingController controller,
    String label,
    String hint,
    IconData icon,
  ) {
    return TextField(
      controller: controller,
      keyboardType: const TextInputType.numberWithOptions(
        decimal: true,
      ),
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: Icon(icon),
        border: const OutlineInputBorder(),
      ),
    );
  }

  Widget _row(String label, String value, {bool bold = false}) {
    final style = TextStyle(
      fontWeight: bold ? FontWeight.bold : FontWeight.normal,
    );

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Expanded(child: Text(label, style: style)),
          Text(value, style: style),
        ],
      ),
    );
  }
}
