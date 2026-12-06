import 'package:flutter/material.dart';
import '../../../shared/widgets/result_share.dart';
import '../../../shared/utils/input_checks.dart';
import '../../../shared/widgets/number_field.dart';
import '../../../shared/widgets/field_help.dart';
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
        SnackBar(
          content: Text(
            context.tr('กรุณากรอกรายได้ต่อปีก่อน', 'Please enter your annual income first'),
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
        title: Text(context.tr('คำนวณภาษี', 'Income tax')),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: [
            const SourceNote(sources: [DataSources.revenueDepartment, DataSources.socialSecurityOffice]),
            Text(
              context.tr('คำนวณภาษี', 'Income tax'),
              style: TextStyle(
                fontSize: 26,
                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              context.tr('ลองคำนวณภาษีเบื้องต้นของคุณ', 'Estimate your personal income tax'),
              style: TextStyle(
                color:
                    Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),

            const SizedBox(height: 24),

            _buildInput(
              controller:
                  incomeController,
              label:
                  context.tr('รายได้ทั้งปี', 'Annual income'),
              hint:
                  context.tr('เช่น 360000', 'e.g. 360000'),
              icon:
                  Icons.payments,
              help: FieldHelp.annualIncome,
              check: InputChecks.annualIncome(context),
            ),

            const SizedBox(height: 16),

            _buildInput(
              controller:
                  socialSecurityController,
              label:
                  context.tr('ประกันสังคมทั้งปี', 'Social security for the year'),
              hint:
                  context.tr('เช่น 9000', 'e.g. 9000'),
              icon:
                  Icons.health_and_safety,
              help: FieldHelp.socialSecurityYear,
              check: InputChecks.socialSecurityYear(context),
            ),

            const SizedBox(height: 16),

            _buildInput(
              controller:
                  otherDeductionController,
              label:
                  context.tr('ค่าลดหย่อนอื่น ๆ', 'Other deductions'),
              hint:
                  context.tr('เช่น 50000', 'e.g. 50000'),
              icon:
                  Icons.receipt_long,
              help: FieldHelp.otherDeductions,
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
                    Text(
                  context.tr('คำนวณภาษี', 'Calculate tax'),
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
              ResultShare(
                title: context.tr('ภาษีเงินได้', 'Income tax'),
                children: [_buildResult()],
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildInput({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    FieldHelp? help,
    InputCheck? check,
  }) {
    return NumberField(
      controller: controller,
      label: label,
      hint: hint,
      icon: icon,
      help: help,
      check: check,
    );
  }

  Widget _buildResult() {
    return Column(
      crossAxisAlignment:
          CrossAxisAlignment.start,

      children: [
        Text(
          context.tr('ผลการคำนวณ', 'Result'),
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
                  context.tr('รายได้ทั้งปี', 'Annual income'),
                  annualIncome,
                ),

                _buildRow(
                  context.tr('ค่าใช้จ่าย', 'Expenses'),
                  expenses,
                ),

                _buildRow(
                  context.tr('ลดหย่อนส่วนตัว', 'Personal allowance'),
                  personalAllowance,
                ),
                _buildRow(
                  context.tr('ประกันสังคม', 'Social security'),
                  socialSecurity,
                ),

                _buildRow(
                  context.tr('ค่าลดหย่อนอื่น', 'Other deductions'),
                  otherDeductions,
                ),

                const Divider(
                  height: 32,
                ),

                _buildRow(
                  context.tr('เงินได้สุทธิ', 'Taxable income'),
                  taxableIncome,
                ),

                const Divider(
                  height: 32,
                ),

                _buildRow(
                  context.tr('ภาษีโดยประมาณ', 'Estimated tax'),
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
            color: Theme.of(context).colorScheme.primary
                .withValues(
              alpha: 0.08,
            ),

            borderRadius:
                BorderRadius.circular(
              16,
            ),
          ),

          child: Text(
            context.tr('ผลลัพธ์นี้เป็นการประมาณการ '
            'ภาษีจริงอาจแตกต่างตามสิทธิ '
            'ค่าลดหย่อน และเงื่อนไขของแต่ละบุคคล', 'This is an estimate. Your actual tax may differ depending on your rights, deductions and personal circumstances.'),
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

      child: SizedBox(
        width: double.infinity,
        child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 12,
        runSpacing: 2,
        children: [
          Text(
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
      ),
    );
  }
}