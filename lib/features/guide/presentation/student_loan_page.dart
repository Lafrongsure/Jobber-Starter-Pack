import 'package:flutter/material.dart';
import '../../../core/i18n/app_language.dart';

import '../../../core/config/data_sources.dart';
import '../../../shared/widgets/number_field.dart';
import '../../../shared/widgets/source_note.dart';

class StudentLoanPage extends StatelessWidget {
  const StudentLoanPage({super.key});

  static const _studentLoanFund = DataSource(
    'กยศ.',
    'https://www.studentloan.or.th',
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
          const SourceNote(
            label: 'กฎเกณฑ์ กยศ. ล่าสุด',
            sources: [_studentLoanFund],
          ),
          const Text(
            'จบแล้วต้องทำอะไรกับ กยศ. 🎓',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          _step(
            '1',
            'มีระยะปลอดหนี้ 2 ปี',
            'หลังจบการศึกษาหรือเลิกเรียน ยังไม่ต้องจ่าย 2 ปี '
                'งวดแรกครบกำหนดวันที่ 5 กรกฎาคม หลังพ้นระยะปลอดหนี้',
          ),
          _step(
            '2',
            'เช็กยอดหนี้และตารางผ่อนในแอป กยศ. Connect',
            'กยศ. จะส่งหนังสือแจ้งภาระหนี้พร้อมตารางผ่อน 15 ปี '
                'ให้ดูยอดจากแอป กยศ. Connect เป็นหลัก',
          ),
          _step(
            '3',
            'งวดแรกจ่ายเอง ปีต่อ ๆ ไปหักผ่านนายจ้าง',
            'ถ้าทำงานมีเงินเดือน กยศ. จะหักเงินเดือนผ่านนายจ้างตั้งแต่งวดปีที่ 2 '
                'เช็กยอดที่ถูกหักในสลิปเงินเดือนทุกเดือน',
          ),
          _step(
            '4',
            'ดอกเบี้ยและเบี้ยปรับต่ำ แต่อย่าค้าง',
            'ดอกเบี้ยไม่เกิน 1% ต่อปี เงินเพิ่มกรณีจ่ายช้าไม่เกิน 0.5% ต่อปี '
                'และเงินที่จ่ายจะหักเงินต้นก่อน ถ้าจ่ายไม่ไหว ติดต่อขอปรับโครงสร้างหนี้ได้',
          ),
          const SizedBox(height: 8),
          const InfoBox(
            '💡 เคล็ดลับ\n'
            '• ตั้งเตือนในแอปนี้: เปิด "มีหนี้ กยศ." ในหน้าโปรไฟล์ '
            'จะมีการ์ดเตือนก่อนครบกำหนด 5 ก.ค.\n'
            '• กรอกค่าผ่อน กยศ. ในหน้า "ค่าครองชีพในเมือง" ช่องผ่อนหนี้ '
            'จะได้รู้ว่าเหลือเงินใช้จริงเท่าไร\n'
            '• ตัวเลขและกฎเกณฑ์ กยศ. เปลี่ยนได้ ยึดตามที่แจ้งในแอป กยศ. Connect',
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
