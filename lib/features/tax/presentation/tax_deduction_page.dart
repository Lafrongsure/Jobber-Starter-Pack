import 'package:flutter/material.dart';
import '../../../shared/widgets/result_share.dart';
import '../../../shared/utils/format.dart';
import '../../../core/config/thai_rates.dart';
import '../../../shared/utils/input_checks.dart';
import '../../../shared/widgets/number_field.dart';
import '../../../shared/widgets/field_help.dart';
import '../../../core/i18n/app_language.dart';
import '../../../shared/utils/input_memory.dart';
import '../../../shared/widgets/source_note.dart';
import '../../../core/config/data_sources.dart';

import '../../social_security/domain/social_security_calculator.dart';
import '../domain/tax_deduction_planner.dart';
import '../../../core/theme/status_colors.dart';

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
        SnackBar(
          content: Text(context.tr('กรุณากรอกรายได้ทั้งปีก่อน', 'Please enter your annual income first')),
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

    return context.tr('${buffer.toString()} บาท', '${buffer.toString()} baht');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.tr('วางแผนลดหย่อน', 'Tax deductions')),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const SourceNote(sources: [DataSources.revenueDepartment]),
          Text(
            context.tr('ลดหย่อนแล้วประหยัดเท่าไร?', 'How much do deductions save?'),
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            context.tr('กรอกเฉพาะรายการที่มี ช่องไหนไม่มีปล่อยว่างได้', 'Fill in only what you have. Leave the rest blank.'),
            style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant),
          ),
          const SizedBox(height: 20),
          _input(
            incomeController,
            context.tr('รายได้ทั้งปี (เงินเดือน × 12 + โบนัส)', 'Annual income (salary × 12 + bonus)'),
            context.tr('เช่น 420000', 'e.g. 420000'),
            Icons.payments,
            null,
            InputChecks.annualIncome(context),
          ),
          const SizedBox(height: 4),
          Text(
            context.tr('ลดหย่อนส่วนตัว 60,000 และประกันสังคมคิดให้อัตโนมัติ', 'The 60,000 personal allowance and social security are included automatically'),
            style: TextStyle(
              fontSize: 12,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
          _section(context.tr('ครอบครัว', 'Family')),
          Row(
            children: [
              Expanded(
                child: Text(
                  context.tr('เลี้ยงดูพ่อแม่ (อายุ 60+ รายได้ไม่เกิน 30,000/ปี)', 'Parents you support (60+, income up to 30,000/yr)'),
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
          _section(context.tr('ประกัน', 'Insurance')),
          _input(lifeController, context.tr('เบี้ยประกันชีวิต', 'Life insurance premium'), context.tr('ไม่เกิน 100,000', 'Up to 100,000'),
              Icons.favorite_outline, FieldHelp.insurance,
              InputChecks.capped(context, ThaiRates.lifeInsuranceCap)),
          const SizedBox(height: 12),
          _input(healthController, context.tr('เบี้ยประกันสุขภาพตัวเอง', 'Your health insurance premium'),
              context.tr('ไม่เกิน 25,000', 'Up to 25,000'), Icons.local_hospital_outlined, FieldHelp.insurance,
              InputChecks.capped(context, ThaiRates.healthInsuranceCap)),
          const SizedBox(height: 12),
          _input(parentsHealthController, context.tr('เบี้ยประกันสุขภาพพ่อแม่', 'Parents\' health insurance premium'),
              context.tr('ไม่เกิน 15,000', 'Up to 15,000'), Icons.elderly, FieldHelp.insurance,
              InputChecks.capped(context, ThaiRates.parentsHealthInsuranceCap)),
          _section(context.tr('กองทุน', 'Funds')),
          _input(pvdController, context.tr('เงินสะสมกองทุนสำรองเลี้ยงชีพ (ส่วนของเรา)', 'Your provident fund contributions'),
              context.tr('ดูในสลิปเงินเดือน', 'See your payslip'), Icons.savings_outlined, FieldHelp.providentFund,
              InputChecks.percentOfIncome(context, ThaiRates.providentFundRate, _income)),
          const SizedBox(height: 12),
          _input(rmfController, 'RMF', context.tr('ไม่เกิน 30% ของรายได้', 'Up to 30% of income'),
              Icons.trending_up, FieldHelp.rmf,
              InputChecks.percentOfIncome(context, ThaiRates.rmfRate, _income)),
          const SizedBox(height: 12),
          _input(thaiEsgController, 'Thai ESG', context.tr('ไม่เกิน 30% ของรายได้', 'Up to 30% of income'),
              Icons.eco_outlined, FieldHelp.thaiEsg,
              InputChecks.percentOfIncome(context, ThaiRates.thaiEsgRate, _income, cap: ThaiRates.thaiEsgCap)),
          _section(context.tr('อื่น ๆ', 'Other')),
          _input(homeLoanController, context.tr('ดอกเบี้ยเงินกู้ซื้อบ้าน', 'Home loan interest'),
              context.tr('ไม่เกิน 100,000', 'Up to 100,000'), Icons.home_outlined, FieldHelp.homeLoan,
              InputChecks.capped(context, ThaiRates.homeLoanInterestCap)),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: calculate,
              icon: const Icon(Icons.calculate),
              label: Text(context.tr('คำนวณ', 'Calculate')),
            ),
          ),
          if (result != null)
            ResultShare(
              title: context.tr('ลดหย่อนภาษี', 'Tax deductions'),
              children: _buildResult(result!),
            ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  List<Widget> _buildResult(DeductionResult r) {
    return [
      const SizedBox(height: 28),
      Card(
        color: Color.alphaBlend(Colors.green.withValues(alpha: 0.08), Theme.of(context).colorScheme.surface),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Text(context.tr('ประหยัดภาษีได้', 'Tax saved')),
              const SizedBox(height: 4),
              Text(
                _baht(r.saved),
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: context.goodColor,
                ),
              ),
              const SizedBox(height: 12),
              _row(context.tr('ภาษีก่อนลดหย่อนเพิ่ม', 'Tax before extra deductions'), _baht(r.taxBefore)),
              _row(context.tr('ภาษีหลังลดหย่อน', 'Tax after deductions'), _baht(r.taxAfter), bold: true),
            ],
          ),
        ),
      ),
      const SizedBox(height: 16),
      Text(
        context.tr('รายการลดหย่อนที่ใช้ได้', 'Deductions you can claim'),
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
                      _row(context.tr(line.label, line.labelEn), _baht(line.allowed)),
                      if (line.isCapped)
                        Text(
                          context.tr('กรอก ${_baht(line.claimed)} '
                          'แต่ใช้สิทธิได้แค่นี้ (${line.rule})', 'You entered ${_baht(line.claimed)} but can only claim this much (${line.ruleEn})'),
                          style: TextStyle(
                            fontSize: 12,
                            color: context.warnColor,
                          ),
                        ),
                    ],
                  ),
                ),
              const Divider(),
              _row(context.tr('รวมลดหย่อน', 'Total deductions'), _baht(r.totalDeductions), bold: true),
              _row(context.tr('เงินได้สุทธิ', 'Taxable income'), _baht(r.taxableAfter)),
            ],
          ),
        ),
      ),
      const SizedBox(height: 16),
      _insight(r),
      const SizedBox(height: 16),
      Text(
        context.tr('ตัวเลขเป็นการประมาณจากสิทธิลดหย่อนหลัก ปีภาษี 2569 '
        'บางปีมีมาตรการพิเศษเพิ่ม (เช่น Easy E-Receipt) '
        'ตรวจสอบสิทธิล่าสุดที่กรมสรรพากร (rd.go.th) '
        'ข้อมูลนี้ไม่ใช่คำแนะนำการลงทุน', 'Estimates use the main deductions for tax year 2026. Some years add special schemes (such as Easy E-Receipt). Check the latest rules at rd.go.th. This is not investment advice.'),
        style: TextStyle(
          fontSize: 12,
          color: Theme.of(context).colorScheme.onSurfaceVariant,
        ),
      ),
    ];
  }

  Widget _insight(DeductionResult r) {
    final List<String> points;

    if (r.taxBefore <= 0) {
      points = [
        context.tr('รายได้ระดับนี้ยังไม่ต้องเสียภาษี จึงไม่จำเป็นต้องซื้อประกันหรือกองทุนเพื่อลดหย่อน', 'At this income you pay no tax, so there is no need to buy insurance or funds for deductions.'),
        context.tr('ช่วงนี้เน้นเก็บเงินสำรองฉุกเฉิน 3–6 เดือนของค่าใช้จ่ายก่อน', 'Focus on building an emergency fund of 3–6 months of expenses first.'),
        context.tr('แต่ยังต้องยื่นแบบภาษี (ภ.ง.ด.90/91) ถ้ารายได้ทั้งปีถึงเกณฑ์ เพื่อขอคืนภาษีที่ถูกหักไว้', 'You still need to file (PND 90/91) if your income is over the threshold, to get back any tax withheld.'),
      ];
    } else {
      final per1000 = (r.marginalRate * 1000).round();
      final rate = (r.marginalRate * 100).round();

      points = [
        if (r.taxAfter > 0)
          context.tr('ตอนนี้อยู่ขั้นภาษี $rate% ทุก 1,000 บาทที่ลดหย่อนเพิ่ม ประหยัดภาษีได้ประมาณ $per1000 บาท', 'You are in the $rate% bracket. Every extra 1,000 baht of deductions saves about $per1000 baht in tax.'),
        if (r.taxAfter <= 0)
          context.tr('ลดหย่อนจนไม่ต้องเสียภาษีแล้ว ลดหย่อนเพิ่มอีกจะไม่ช่วยประหยัดภาษี', 'Your deductions already bring your tax to zero. More deductions will not save anything.'),
        if (r.taxAfter > 0 && r.rmfRoom > 0)
          context.tr('ยังซื้อ RMF เพื่อลดหย่อนได้อีก ${_baht(r.rmfRoom)} (ต้องถือ 5 ปีขึ้นไปและจนอายุ 55)', 'You can still buy up to ${_baht(r.rmfRoom)} of RMF (hold 5+ years and until age 55)'),
        if (r.taxAfter > 0 && r.thaiEsgRoom > 0)
          context.tr('ยังซื้อ Thai ESG ได้อีก ${_baht(r.thaiEsgRoom)} (ต้องถือ 5 ปี)', 'You can still buy up to ${_baht(r.thaiEsgRoom)} of Thai ESG (hold 5 years)'),
        context.tr('ซื้อประกันหรือกองทุนเพราะเหมาะกับเป้าหมายและรับความเสี่ยงได้ ไม่ใช่เพื่อลดภาษีอย่างเดียว', 'Buy insurance or funds because they fit your goals and risk, not only to cut tax.'),
      ];
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.tr('สรุปสำหรับคุณ', 'Summary for you'),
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
    IconData icon, [
    FieldHelp? help,
    InputCheck? check,
  ]) {
    return NumberField(
      controller: controller,
      label: label,
      hint: hint,
      icon: icon,
      help: help,
      check: check,
    );
  }

  double _income() => parseNumber(incomeController.text);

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
