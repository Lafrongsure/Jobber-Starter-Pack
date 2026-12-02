import 'package:flutter/material.dart';
import '../../../core/i18n/app_language.dart';

import '../../../core/config/data_sources.dart';
import '../../../shared/widgets/number_field.dart';
import '../../../shared/widgets/source_note.dart';

class StudentLoanPage extends StatelessWidget {
  const StudentLoanPage({super.key});

  static final _studentLoanFund = DataSource(
    'กยศ.',
    'https://www.studentloan.or.th',
    nameEn: 'Student Loan Fund',
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.tr('กยศ. หลังเรียนจบ', 'Student loan (กยศ.)')),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SourceNote(
            label: context.tr('กฎเกณฑ์ กยศ. ล่าสุด', 'Latest Student Loan Fund rules'),
            sources: [_studentLoanFund],
          ),
          Text(
            context.tr('จบแล้วต้องทำอะไรกับ กยศ. 🎓', 'Your student loan after graduation 🎓'),
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          _step(
            '1',
            context.tr('มีระยะปลอดหนี้ 2 ปี', '2-year grace period'),
            context.tr('หลังจบการศึกษาหรือเลิกเรียน ยังไม่ต้องจ่าย 2 ปี '
                'งวดแรกครบกำหนดวันที่ 5 กรกฎาคม หลังพ้นระยะปลอดหนี้', 'You pay nothing for 2 years after you graduate or leave school. The first installment is due on 5 July after the grace period ends.'),
          ),
          _step(
            '2',
            context.tr('เช็กยอดหนี้และตารางผ่อนในแอป กยศ. Connect', 'Check your balance and schedule in the กยศ. Connect app'),
            context.tr('กยศ. จะส่งหนังสือแจ้งภาระหนี้พร้อมตารางผ่อน 15 ปี '
                'ให้ดูยอดจากแอป กยศ. Connect เป็นหลัก', 'The fund sends a debt notice with a 15-year repayment schedule. Treat the กยศ. Connect app as the source of truth.'),
          ),
          _step(
            '3',
            context.tr('งวดแรกจ่ายเอง ปีต่อ ๆ ไปหักผ่านนายจ้าง', 'Pay the first installment yourself, then via payroll'),
            context.tr('ถ้าทำงานมีเงินเดือน กยศ. จะหักเงินเดือนผ่านนายจ้างตั้งแต่งวดปีที่ 2 '
                'เช็กยอดที่ถูกหักในสลิปเงินเดือนทุกเดือน', 'If you have a salaried job, the fund deducts payments through your employer from year 2. Check the deduction on every payslip.'),
          ),
          _step(
            '4',
            context.tr('ดอกเบี้ยและเบี้ยปรับต่ำ แต่อย่าค้าง', 'Low interest and penalties, but do not fall behind'),
            context.tr('ดอกเบี้ยไม่เกิน 1% ต่อปี เงินเพิ่มกรณีจ่ายช้าไม่เกิน 0.5% ต่อปี '
                'และเงินที่จ่ายจะหักเงินต้นก่อน ถ้าจ่ายไม่ไหว ติดต่อขอปรับโครงสร้างหนี้ได้', 'Interest is at most 1% a year and the late penalty at most 0.5% a year. Payments go to the principal first. If you cannot pay, ask to restructure the debt.'),
          ),
          const SizedBox(height: 8),
          InfoBox(
            context.tr('💡 เคล็ดลับ\n'
            '• ตั้งเตือนในแอปนี้: เปิด "มีหนี้ กยศ." ในหน้าโปรไฟล์ '
            'จะมีการ์ดเตือนก่อนครบกำหนด 5 ก.ค.\n'
            '• กรอกค่าผ่อน กยศ. ในหน้า "ค่าครองชีพในเมือง" ช่องผ่อนหนี้ '
            'จะได้รู้ว่าเหลือเงินใช้จริงเท่าไร\n'
            '• ตัวเลขและกฎเกณฑ์ กยศ. เปลี่ยนได้ ยึดตามที่แจ้งในแอป กยศ. Connect', '💡 Tips\n• Get reminders here: turn on "I have a student loan" in Profile to see a card before the 5 July due date.\n• Enter your loan payment under debt payments in "Cost of living" to see what you really have left.\n• Figures and rules can change. Follow what the กยศ. Connect app says.'),
          ),
        ],
      ),
    );
  }

  Widget _step(String number, String title, String detail) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(radius: 14, child: Text(number)),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(detail, style: const TextStyle(height: 1.5)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
