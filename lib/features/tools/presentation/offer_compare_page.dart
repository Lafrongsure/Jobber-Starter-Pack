import 'package:flutter/material.dart';
import '../../../shared/widgets/result_share.dart';
import '../../../shared/utils/input_checks.dart';
import '../../../shared/widgets/field_help.dart';
import '../../../core/i18n/app_language.dart';
import '../../../shared/widgets/source_note.dart';
import '../../../core/config/data_sources.dart';

import '../../../shared/utils/format.dart';
import '../../../shared/widgets/number_field.dart';
import '../domain/offer_comparison.dart';

class _OfferForm {
  final name = TextEditingController();
  final salary = TextEditingController();
  final bonus = TextEditingController();
  final pvd = TextEditingController();
  final allowance = TextEditingController();
  final commute = TextEditingController();

  List<TextEditingController> get all =>
      [name, salary, bonus, pvd, allowance, commute];

  JobOffer toOffer(int index, BuildContext context) {
    return JobOffer(
      name: name.text.trim().isEmpty
          ? context.tr('บริษัท ${index + 1}', 'Company ${index + 1}')
          : name.text.trim(),
      monthlySalary: parseNumber(salary.text),
      bonusMonths: parseNumber(bonus.text),
      employerPvdPercent: parseNumber(pvd.text),
      allowancePerMonth: parseNumber(allowance.text),
      commutePerMonth: parseNumber(commute.text),
    );
  }

  void dispose() {
    for (final c in all) {
      c.dispose();
    }
  }
}

class OfferComparePage extends StatefulWidget {
  const OfferComparePage({super.key});

  @override
  State<OfferComparePage> createState() => _OfferComparePageState();
}

class _OfferComparePageState extends State<OfferComparePage> {
  static const maxOffers = 3;

  final List<_OfferForm> forms = [_OfferForm(), _OfferForm()];
  List<OfferResult> results = [];

  @override
  void dispose() {
    for (final form in forms) {
      form.dispose();
    }
    super.dispose();
  }

  void compare() {
    final offers = [
      for (var i = 0; i < forms.length; i++) forms[i].toOffer(i, context),
    ];

    final valid = offers.where((o) => o.monthlySalary > 0).length;

    if (valid < 2) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(context.tr('กรอกเงินเดือนอย่างน้อย 2 บริษัทก่อน', 'Enter salaries for at least 2 companies first')),
        ),
      );
      return;
    }

    FocusScope.of(context).unfocus();

    setState(() {
      results = OfferComparison.compare(offers);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.tr('เทียบข้อเสนองาน', 'Compare job offers')),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const SourceNote(sources: [DataSources.revenueDepartment, DataSources.socialSecurityOffice]),
          Text(
            context.tr('เงินเดือนสูงกว่าไม่ได้แปลว่าได้เงินจริงมากกว่า '
            'ลองใส่โบนัส กองทุนสำรองเลี้ยงชีพ และค่าเดินทางด้วย', 'A higher salary does not always mean more money. Include bonus, provident fund and commuting costs.'),
            style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant),
          ),
          const SizedBox(height: 16),
          for (var i = 0; i < forms.length; i++) _buildForm(i),
          if (forms.length < maxOffers)
            TextButton.icon(
              onPressed: () => setState(() => forms.add(_OfferForm())),
              icon: const Icon(Icons.add),
              label: Text(context.tr('เพิ่มบริษัท', 'Add company')),
            ),
          const SizedBox(height: 8),
          FilledButton.icon(
            onPressed: compare,
            icon: const Icon(Icons.compare_arrows),
            label: Text(context.tr('เปรียบเทียบ', 'Compare')),
          ),
          if (results.isNotEmpty)
            ResultShare(
              title: context.tr('เทียบข้อเสนองาน', 'Job offer comparison'),
              children: _buildResults(),
            ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _buildForm(int index) {
    final form = forms[index];

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: form.name,
                    decoration: InputDecoration(
                      labelText: context.tr('ชื่อบริษัท ${index + 1}', 'Company name ${index + 1}'),
                      border: const OutlineInputBorder(),
                    ),
                  ),
                ),
                if (forms.length > 2)
                  IconButton(
                    onPressed: () {
                      setState(() {
                        forms.removeAt(index).dispose();
                        results = [];
                      });
                    },
                    icon: const Icon(Icons.delete_outline),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            NumberField(
              controller: form.salary,
              label: context.tr('เงินเดือน', 'Salary'),
              check: InputChecks.monthlySalary(context),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: NumberField(
                    controller: form.bonus,
                    label: context.tr('โบนัส', 'Bonus'),
                    check: InputChecks.bonusMonths(context),
                    help: FieldHelp.bonusMonths,
                    suffix: context.tr('เดือน', 'months'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: NumberField(
                    controller: form.pvd,
                    label: context.tr('PVD บริษัทสมทบ', 'Employer PVD'),
                    check: InputChecks.employerPvdPercent(context),
                    help: FieldHelp.employerPvd,
                    suffix: '%',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: NumberField(
                    controller: form.allowance,
                    label: context.tr('เบี้ยเลี้ยง/เดือน', 'Allowance/month'),
                    help: FieldHelp.allowance,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: NumberField(
                    controller: form.commute,
                    label: context.tr('ค่าเดินทาง/เดือน', 'Commute/month'),
                    help: FieldHelp.commute,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildResults() {
    final best = results.first;

    return [
      const SizedBox(height: 24),
      Text(
        context.tr('ผลการเปรียบเทียบ', 'Comparison'),
        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      ),
      const SizedBox(height: 8),
      for (var i = 0; i < results.length; i++)
        Card(
          color: i == 0 ? Color.alphaBlend(Colors.green.withValues(alpha: 0.08), Theme.of(context).colorScheme.surface) : null,
          margin: const EdgeInsets.only(bottom: 12),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${i == 0 ? '🏆 ' : ''}${results[i].offer.name}',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                ResultRow(
                  context.tr('สุทธิเฉลี่ย/เดือน (รวมโบนัส)', 'Avg take-home/month (incl. bonus)'),
                  formatBaht(results[i].netPerMonth),
                ),
                ResultRow(
                  context.tr('PVD ที่บริษัทสมทบ/เดือน', 'Employer PVD/month'),
                  formatBaht(results[i].employerPvdPerMonth),
                ),
                ResultRow(
                  context.tr('หักค่าเดินทาง/เดือน', 'Minus commute/month'),
                  '-${formatBaht(results[i].offer.commutePerMonth)}',
                ),
                const Divider(),
                ResultRow(
                  context.tr('มูลค่าจริงต่อเดือน', 'Real value per month'),
                  formatBaht(results[i].realValuePerMonth),
                  bold: true,
                ),
                if (i > 0)
                  Text(
                    context.tr('น้อยกว่าอันดับ 1 อยู่ ${formatBaht(best.realValuePerMonth - results[i].realValuePerMonth)}/เดือน', '${formatBaht(best.realValuePerMonth - results[i].realValuePerMonth)}/month less than #1'),
                    style: TextStyle(
                      fontSize: 12,
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
              ],
            ),
          ),
        ),
      InfoBox(
        context.tr('💡 ตัวเลขยังไม่รวมสิ่งที่วัดเป็นเงินยาก เช่น ประกันสุขภาพกลุ่ม '
        'วันลาพักร้อน การทำงานแบบ hybrid โอกาสเติบโต และวัฒนธรรมองค์กร '
        'ลองชั่งน้ำหนักเรื่องเหล่านี้ประกอบด้วย', '💡 This leaves out things that are hard to price, such as group health insurance, annual leave, hybrid work, growth and company culture. Weigh those too.'),
      ),
    ];
  }
}
