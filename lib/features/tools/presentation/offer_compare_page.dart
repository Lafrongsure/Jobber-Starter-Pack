import 'package:flutter/material.dart';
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

  JobOffer toOffer(int index) {
    return JobOffer(
      name: name.text.trim().isEmpty
          ? 'บริษัท ${index + 1}'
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
      for (var i = 0; i < forms.length; i++) forms[i].toOffer(i),
    ];

    final valid = offers.where((o) => o.monthlySalary > 0).length;

    if (valid < 2) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('กรอกเงินเดือนอย่างน้อย 2 บริษัทก่อนค่ะ'),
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
            'เงินเดือนสูงกว่าไม่ได้แปลว่าได้เงินจริงมากกว่า '
            'ลองใส่โบนัส กองทุนสำรองเลี้ยงชีพ และค่าเดินทางด้วย',
            style: TextStyle(color: Colors.grey.shade600),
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
          if (results.isNotEmpty) ..._buildResults(),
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
                      labelText: 'ชื่อบริษัท ${index + 1}',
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
            NumberField(controller: form.salary, label: 'เงินเดือน'),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: NumberField(
                    controller: form.bonus,
                    label: 'โบนัส',
                    suffix: 'เดือน',
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: NumberField(
                    controller: form.pvd,
                    label: 'PVD บริษัทสมทบ',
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
                    label: 'เบี้ยเลี้ยง/เดือน',
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: NumberField(
                    controller: form.commute,
                    label: 'ค่าเดินทาง/เดือน',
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
      const Text(
        'ผลการเปรียบเทียบ',
        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      ),
      const SizedBox(height: 8),
      for (var i = 0; i < results.length; i++)
        Card(
          color: i == 0 ? Colors.green.withValues(alpha: 0.08) : null,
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
                  'สุทธิเฉลี่ย/เดือน (รวมโบนัส)',
                  formatBaht(results[i].netPerMonth),
                ),
                ResultRow(
                  'PVD ที่บริษัทสมทบ/เดือน',
                  formatBaht(results[i].employerPvdPerMonth),
                ),
                ResultRow(
                  'หักค่าเดินทาง/เดือน',
                  '-${formatBaht(results[i].offer.commutePerMonth)}',
                ),
                const Divider(),
                ResultRow(
                  'มูลค่าจริงต่อเดือน',
                  formatBaht(results[i].realValuePerMonth),
                  bold: true,
                ),
                if (i > 0)
                  Text(
                    'น้อยกว่าอันดับ 1 อยู่ ${formatBaht(best.realValuePerMonth - results[i].realValuePerMonth)}/เดือน',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey.shade700,
                    ),
                  ),
              ],
            ),
          ),
        ),
      const InfoBox(
        '💡 ตัวเลขยังไม่รวมสิ่งที่วัดเป็นเงินยาก เช่น ประกันสุขภาพกลุ่ม '
        'วันลาพักร้อน การทำงานแบบ hybrid โอกาสเติบโต และวัฒนธรรมองค์กร '
        'ลองชั่งน้ำหนักเรื่องเหล่านี้ประกอบด้วย',
      ),
    ];
  }
}
