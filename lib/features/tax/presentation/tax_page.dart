import 'package:flutter/material.dart';
import '../../../core/i18n/app_language.dart';
import '../../../shared/utils/input_memory.dart';
import '../../../shared/widgets/source_note.dart';
import '../../../core/config/data_sources.dart';

import '../../../shared/utils/format.dart';

import '../domain/tax_calculator.dart';
import '../domain/tax_profile.dart';

class TaxPage extends StatefulWidget {
  final double? annualIncome;
  final double? socialSecurity;

  const TaxPage({
    super.key,
    this.annualIncome,
    this.socialSecurity,
  });

  @override
  State<TaxPage> createState() =>
      _TaxPageState();
}

class _TaxPageState
    extends State<TaxPage> {
  final incomeController =
      TextEditingController();

  final socialSecurityController =
      TextEditingController();

  final otherDeductionController =
      TextEditingController();

  double annualIncome = 0;
  double expenses = 0;
  double socialSecurity = 0;
  double otherDeductions = 0;
  double taxableIncome = 0;

  static const double personalAllowance =
      TaxProfile.defaultPersonalAllowance;
  double tax = 0;

  Map<String, TextEditingController> get _memoryFields => {
        'income': incomeController,
        'socialSecurity': socialSecurityController,
        'other': otherDeductionController,
      };

  void calculate() {
    final income =
        double.tryParse(
              incomeController.text,
            ) ??
            0;

    final socialSecurity =
        double.tryParse(
              socialSecurityController.text,
            ) ??
            0;

    final otherDeductions =
        double.tryParse(
              otherDeductionController.text,
            ) ??
            0;

    if (income <= 0) {
      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
            'กรุณากรอกรายได้ต่อปีก่อนค่ะ',
          ),
        ),
      );

      return;
    }

    final calculatedExpenses =
        TaxCalculator.calculateExpenses(
      income,
    );

    final profile = TaxProfile(
      taxYear: 2026,
      socialSecurityDeduction:
          socialSecurity,
      otherDeductions:
          otherDeductions,
    );

    final calculatedTax =
        TaxCalculator.calculateTax(
      annualIncome: income,
      profile: profile,
    );

    final calculatedTaxableIncome =
        TaxCalculator.calculateTaxableIncome(
      annualIncome: income,
      profile: profile,
    );

    InputMemory.save('tax', _memoryFields);

    setState(() {
      annualIncome = income;

      expenses =
          calculatedExpenses;

      this.socialSecurity =
          socialSecurity;

      this.otherDeductions =
          otherDeductions;

      taxableIncome =
          calculatedTaxableIncome;

      tax = calculatedTax;
    });
  }
  @override
  void initState() {
  super.initState();

    InputMemory.restore('tax', _memoryFields);

  if (widget.annualIncome != null) {
    incomeController.text =
        widget.annualIncome!.toStringAsFixed(0);
  }

  if (widget.socialSecurity != null) {
    socialSecurityController.text =
        widget.socialSecurity!.toStringAsFixed(0);
  }
  }

  @override
  void dispose() {
    incomeController.dispose();
    socialSecurityController.dispose();
    otherDeductionController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.tr('ภาษี', 'Tax')),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: [
            const SourceNote(sources: [DataSources.revenueDepartment, DataSources.socialSecurityOffice]),
            const Text(
              'วางแผนภาษี 🧾',
              style: TextStyle(
                fontSize: 26,
                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              'ลองคำนวณภาษีเบื้องต้นของคุณ',
              style: TextStyle(
                color:
                    Colors.grey.shade600,
              ),
            ),

            const SizedBox(height: 24),

            _buildInput(
              controller:
                  incomeController,
              label:
                  'รายได้ทั้งปี',
              hint:
                  'เช่น 360000',
              icon:
                  Icons.payments,
            ),

            const SizedBox(height: 16),

            _buildInput(
              controller:
                  socialSecurityController,
              label:
                  'ประกันสังคมทั้งปี',
              hint:
                  'เช่น 9000',
              icon:
                  Icons.health_and_safety,
            ),

            const SizedBox(height: 16),

            _buildInput(
              controller:
                  otherDeductionController,
              label:
                  'ค่าลดหย่อนอื่น ๆ',
              hint:
                  'เช่น 50000',
              icon:
                  Icons.receipt_long,
            ),

            const SizedBox(height: 24),

            SizedBox(
              width: double.infinity,

              child:
                  FilledButton.icon(
                onPressed: calculate,

                icon:
                    const Icon(
                  Icons.calculate,
                ),

                label:
                    const Text(
                  'คำนวณภาษี',
                ),
              ),
            ),

            const SizedBox(height: 12),

            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () {
                  Navigator.pushNamed(
                    context,
                    '/tax-deduction',
                    arguments: double.tryParse(
                      incomeController.text,
                    ),
                  );
                },
                icon: const Icon(Icons.savings_outlined),
                label: Text(context.tr('วางแผนลดหย่อนภาษีเพิ่ม', 'Plan tax deductions')),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () => Navigator.pushNamed(context, '/tax-filing'),
                icon: const Icon(Icons.upload_file_outlined),
                label: Text(context.tr('วิธียื่นภาษีออนไลน์', 'How to file online')),
              ),
            ),
            const SizedBox(height: 32),

            if (annualIncome > 0)
              _buildResult(),
          ],
        ),
      ),
    );
  }

  Widget _buildInput({
    required TextEditingController
        controller,
    required String label,
    required String hint,
    required IconData icon,
  }) {
    return TextField(
      controller: controller,

      keyboardType:
          const TextInputType
              .numberWithOptions(
        decimal: true,
      ),

      decoration:
          InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon:
            Icon(icon),
        border:
            const OutlineInputBorder(),
      ),
    );
  }

  Widget _buildResult() {
    return Column(
      crossAxisAlignment:
          CrossAxisAlignment.start,

      children: [
        const Text(
          'ผลการคำนวณ',
          style: TextStyle(
            fontSize: 22,
            fontWeight:
                FontWeight.bold,
          ),
        ),

        const SizedBox(height: 16),

        Card(
          child: Padding(
            padding:
                const EdgeInsets.all(20),

            child: Column(
              children: [
                _buildRow(
                  'รายได้ทั้งปี',
                  annualIncome,
                ),

                _buildRow(
                  'ค่าใช้จ่าย',
                  expenses,
                ),

                _buildRow(
                  'ลดหย่อนส่วนตัว',
                  personalAllowance,
                ),
                _buildRow(
                  'ประกันสังคม',
                  socialSecurity,
                ),

                _buildRow(
                  'ค่าลดหย่อนอื่น',
                  otherDeductions,
                ),

                const Divider(
                  height: 32,
                ),

                _buildRow(
                  'เงินได้สุทธิ',
                  taxableIncome,
                ),

                const Divider(
                  height: 32,
                ),

                _buildRow(
                  'ภาษีโดยประมาณ',
                  tax,
                  highlight: true,
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 16),

        Container(
          width: double.infinity,

          padding:
              const EdgeInsets.all(16),

          decoration:
              BoxDecoration(
            color: Colors.indigo
                .withValues(
              alpha: 0.08,
            ),

            borderRadius:
                BorderRadius.circular(
              16,
            ),
          ),

          child: const Text(
            '💡 ผลลัพธ์นี้เป็นการประมาณการ '
            'ภาษีจริงอาจแตกต่างตามสิทธิ '
            'ค่าลดหย่อน และเงื่อนไขของแต่ละบุคคล',
            textAlign:
                TextAlign.center,
          ),
        ),
      ],
    );
  }

  Widget _buildRow(
    String title,
    double amount, {
    bool highlight = false,
  }) {
    return Padding(
      padding:
          const EdgeInsets.symmetric(
        vertical: 8,
      ),

      child: Row(
        mainAxisAlignment:
            MainAxisAlignment.spaceBetween,

        children: [
          Expanded(
            child: Text(
            title,

            style: TextStyle(
              fontSize:
                  highlight
                      ? 18
                      : 16,

              fontWeight:
                  highlight
                      ? FontWeight.bold
                      : FontWeight.normal,
            ),
          ),
          ),
          const SizedBox(width: 12),

          Text(
            formatBaht(amount),

            style: TextStyle(
              fontSize:
                  highlight
                      ? 18
                      : 16,

              fontWeight:
                  FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}