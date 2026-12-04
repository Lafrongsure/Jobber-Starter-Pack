import 'package:flutter/material.dart';

import '../../core/i18n/app_language.dart';

/// คำอธิบายช่องกรอกที่ใช้ศัพท์เฉพาะ: คืออะไร ดูได้จากไหน ไม่มีต้องใส่อะไร
enum FieldHelp {
  annualIncome(
    'รายได้ทั้งปี',
    'Annual income',
    'รายได้ทั้งหมดของปีนี้ก่อนถูกหักอะไรเลย\n\n'
        'คิดง่ายๆ: เงินเดือน × 12 + โบนัส + ค่า OT หรือเงินพิเศษอื่นๆ\n\n'
        'ถ้าเริ่มงานกลางปี ให้คูณเฉพาะเดือนที่ทำงานจริง',
    'All your income this year before anything is deducted.\n\n'
        'Roughly: monthly salary × 12 + bonus + overtime or other extras.\n\n'
        'If you started mid-year, count only the months you actually worked.',
  ),
  socialSecurityYear(
    'ประกันสังคมทั้งปี',
    'Social security for the year',
    'เงินที่ถูกหักเข้าประกันสังคมทั้งปี\n\n'
        'ดูในสลิปเงินเดือน บรรทัด "ประกันสังคม" หรือ "SSO" แล้วคูณด้วยจำนวนเดือนที่ทำงาน\n\n'
        'ปีนี้ถูกหักสูงสุดเดือนละ 875 บาท เต็มปีไม่เกิน 10,500 บาท',
    'The social security contributions deducted from your pay this year.\n\n'
        'Find the "Social security" or "SSO" line on your payslip and multiply by the months you worked.\n\n'
        'This year it is at most 875 baht a month, 10,500 baht for a full year.',
  ),
  otherDeductions(
    'ค่าลดหย่อนอื่นๆ',
    'Other deductions',
    'สิ่งที่ช่วยลดภาษี เช่น เบี้ยประกันชีวิต ประกันสุขภาพ กองทุน RMF / Thai ESG เลี้ยงดูพ่อแม่\n\n'
        'ไม่ต้องรวมลดหย่อนส่วนตัว 60,000 บาท แอปใส่ให้แล้ว\n\n'
        'ถ้ายังไม่มี ปล่อยว่างหรือใส่ 0 ได้เลย อยากรู้ว่ามีอะไรบ้าง ดูหน้า "วางแผนลดหย่อน"',
    'Things that lower your tax, such as life or health insurance, RMF / Thai ESG funds, or supporting your parents.\n\n'
        'Do not include the 60,000-baht personal allowance; the app adds it.\n\n'
        'None yet? Leave it blank or enter 0. See "Tax deductions" for what counts.',
  ),
  providentFund(
    'กองทุนสำรองเลี้ยงชีพ (PVD)',
    'Provident fund (PVD)',
    'เงินออมที่บริษัทหักจากเงินเดือนเราทุกเดือน (มักเป็น 2–15%) แล้วบริษัทสมทบเพิ่มให้อีกส่วน ได้คืนตอนลาออกหรือเกษียณ\n\n'
        'ดูในสลิปเงินเดือน บรรทัด "กองทุนสำรองเลี้ยงชีพ", "PVD" หรือ "Provident Fund" ช่องนี้ใส่ยอด**ส่วนของเรา**ทั้งปี\n\n'
        'ถ้าบริษัทไม่มีกองทุนนี้ หรือไม่ได้สมัคร ปล่อยว่างได้เลย',
    'Savings your employer deducts from your salary each month (often 2–15%), with the company adding its own share. You get it back when you leave or retire.\n\n'
        'Look for "Provident fund" or "PVD" on your payslip. Enter YOUR part for the whole year.\n\n'
        'If your company has no fund or you did not join, leave it blank.',
  ),
  employerPvd(
    'PVD ที่บริษัทสมทบ',
    'Employer PVD',
    'เปอร์เซ็นต์ที่บริษัทใส่เงินเข้ากองทุนสำรองเลี้ยงชีพให้เราเพิ่ม เป็นเหมือนเงินเดือนแฝงที่ได้ตอนลาออก\n\n'
        'ดูในข้อเสนองานหรือถาม HR เช่น บริษัทสมทบ 5% ให้ใส่ 5\n\n'
        'ถ้าบริษัทไม่มี ปล่อยว่าง',
    'The percentage of your salary the company adds to your provident fund. It is like hidden pay you receive when you leave.\n\n'
        'Check the offer or ask HR. For a 5% match, enter 5.\n\n'
        'If there is none, leave it blank.',
  ),
  bonusMonths(
    'โบนัส (กี่เดือน)',
    'Bonus (months)',
    'โบนัสต่อปีคิดเป็นกี่เท่าของเงินเดือน\n\n'
        'เช่น ได้โบนัส 2 เดือน ใส่ 2 ถ้าได้ครึ่งเดือน ใส่ 0.5\n\n'
        'ถ้าไม่แน่ใจ ใช้ตัวเลขที่ HR บอกตอนสัมภาษณ์ หรือปล่อยว่าง',
    'Your yearly bonus as a number of monthly salaries.\n\n'
        'A 2-month bonus is 2; half a month is 0.5.\n\n'
        'Not sure? Use what HR mentioned, or leave it blank.',
  ),
  allowance(
    'เบี้ยเลี้ยง',
    'Allowance',
    'เงินที่ได้เพิ่มทุกเดือนนอกจากเงินเดือน เช่น ค่าอาหาร ค่าโทรศัพท์ ค่าตำแหน่ง ค่าเดินทางที่บริษัทจ่าย\n\n'
        'ไม่มีปล่อยว่าง',
    'Extra money you get every month on top of salary, such as meal, phone, position or travel allowances.\n\n'
        'None? Leave it blank.',
  ),
  commute(
    'ค่าเดินทาง',
    'Commute',
    'ค่าเดินทางไปกลับที่ทำงานต่อเดือนที่เราจ่ายเอง เช่น รถไฟฟ้า น้ำมัน วินมอเตอร์ไซค์\n\n'
        'ใช้เทียบว่าบริษัทที่ไกลกว่าคุ้มไหม',
    'What you pay each month to get to and from work, such as train fares, fuel or motorbike taxis.\n\n'
        'It shows whether a farther office is still worth it.',
  ),
  rmf(
    'RMF',
    'RMF',
    'กองทุนรวมเพื่อการเลี้ยงชีพ เป็นกองทุนออมเงินเกษียณที่ซื้อแล้วลดภาษีได้\n\n'
        'ซื้อผ่านแอปธนาคารหรือแอปลงทุน ต้องถืออย่างน้อย 5 ปีและจนอายุ 55 ปี\n\n'
        'ถ้ายังไม่เคยซื้อ ปล่อยว่าง',
    'A retirement mutual fund that lowers your tax.\n\n'
        'Bought through banking or investment apps. You must hold it 5+ years and until age 55.\n\n'
        'Never bought one? Leave it blank.',
  ),
  thaiEsg(
    'Thai ESG',
    'Thai ESG',
    'กองทุนรวมไทยเพื่อความยั่งยืน ซื้อแล้วลดภาษีได้\n\n'
        'ซื้อผ่านแอปธนาคารหรือแอปลงทุน ต้องถืออย่างน้อย 5 ปี\n\n'
        'ถ้ายังไม่เคยซื้อ ปล่อยว่าง',
    'A Thai sustainability fund that lowers your tax.\n\n'
        'Bought through banking or investment apps. You must hold it for at least 5 years.\n\n'
        'Never bought one? Leave it blank.',
  ),
  insurance(
    'เบี้ยประกัน',
    'Insurance premiums',
    'เงินที่จ่ายค่าประกันในปีนี้ ดูจากใบเสร็จหรือหนังสือรับรองที่บริษัทประกันส่งมาตอนต้นปี\n\n'
        'ประกันชีวิตต้องเป็นกรมธรรม์ 10 ปีขึ้นไป ส่วนประกันที่บริษัทซื้อให้พนักงานเอามาลดหย่อนไม่ได้\n\n'
        'ไม่มีปล่อยว่าง',
    'The premiums you paid this year. Check the receipt or the certificate your insurer sends early in the year.\n\n'
        'Life insurance must be a policy of 10+ years. Group insurance your employer buys does not count.\n\n'
        'None? Leave it blank.',
  ),
  homeLoan(
    'ดอกเบี้ยเงินกู้ซื้อบ้าน',
    'Home loan interest',
    'ดอกเบี้ยที่จ่ายค่าบ้านหรือคอนโดในปีนี้ ไม่รวมเงินต้น\n\n'
        'ธนาคารส่งหนังสือรับรองดอกเบี้ยให้ตอนต้นปี\n\n'
        'ยังไม่ได้ผ่อนบ้าน ปล่อยว่าง',
    'The interest (not the principal) you paid on a home or condo loan this year.\n\n'
        'Your bank sends an interest certificate early in the year.\n\n'
        'No home loan? Leave it blank.',
  ),
  withholdingTax(
    'ภาษีหัก ณ ที่จ่าย',
    'Withholding tax',
    'ภาษีที่ผู้ว่าจ้างหักไว้ก่อนโอนเงินให้เรา ปกติ 3% ของค่าจ้าง เช่น งาน 10,000 บาท ได้รับจริง 9,700\n\n'
        'ดูยอดในหนังสือ 50 ทวิ ที่ผู้ว่าจ้างแต่ละรายให้มา แล้วรวมกันทั้งปี\n\n'
        'ถ้าไม่มีเอกสาร ปล่อยว่าง แอปจะคิดเป็น 3% ให้',
    'Tax the client keeps before paying you, usually 3%. For a 10,000-baht job you receive 9,700.\n\n'
        'Add up the amounts on the 50 Tawi certificate from each client.\n\n'
        'No certificates? Leave it blank and the app assumes 3%.',
  ),
  takeHome(
    'เงินที่ได้รับจริง',
    'Take-home pay',
    'เงินที่เข้าบัญชีจริงทุกเดือน หลังถูกหักภาษี ประกันสังคม และกองทุนแล้ว\n\n'
        'ดูยอด "รับสุทธิ" ในสลิป หรือคำนวณได้จากหน้า "เงินเดือนสุทธิ"',
    'The money that actually reaches your account each month after tax, social security and fund deductions.\n\n'
        'Use "net pay" on your payslip, or calculate it in "Net salary".',
  ),
  contributionMonths(
    'จำนวนเดือนที่ส่งประกันสังคม',
    'Months of contributions',
    'นับว่าในช่วง 15 เดือนก่อนออกจากงาน มีกี่เดือนที่ถูกหักประกันสังคมในสลิป\n\n'
        'ดูประวัติการส่งเงินสมทบได้ในแอป SSO Plus หรือเว็บ sso.go.th\n\n'
        'ต้องมีอย่างน้อย 6 เดือนถึงจะได้เงินทดแทน',
    'Count how many of the 15 months before you left had social security deducted on your payslip.\n\n'
        'Your contribution history is in the SSO Plus app or at sso.go.th.\n\n'
        'You need at least 6 months to qualify.',
  ),
  workHours(
    'ชั่วโมงทำงานปกติต่อวัน',
    'Normal hours per day',
    'ชั่วโมงทำงานตามสัญญาจ้างในหนึ่งวัน ไม่รวมพักเที่ยง\n\n'
        'ส่วนใหญ่คือ 8 ชั่วโมง ใช้คิดค่าจ้างต่อชั่วโมง',
    'Your contracted working hours per day, excluding lunch.\n\n'
        'Usually 8. It is used to work out your hourly wage.',
  );

  final String title;
  final String titleEn;
  final String body;
  final String bodyEn;

  const FieldHelp(this.title, this.titleEn, this.body, this.bodyEn);
}

/// ปุ่ม ⓘ ท้ายช่องกรอก กดแล้วเปิดคำอธิบาย
class FieldHelpButton extends StatelessWidget {
  final FieldHelp help;

  const FieldHelpButton(this.help, {super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: context.tr('ช่องนี้คืออะไร', 'What is this?'),
      icon: Icon(Icons.info_outline, color: Theme.of(context).colorScheme.primary),
      onPressed: () => showFieldHelp(context, help),
    );
  }
}

void showFieldHelp(BuildContext context, FieldHelp help) {
  final english = context.isEnglish;
  // ตัวหนาแบบง่าย: **ข้อความ**
  final parts = (english ? help.bodyEn : help.body).split('**');

  // isScrollControlled: ให้แผ่นสูงได้ตามเนื้อหา (ค่าเริ่มต้นจำกัดราวครึ่งจอ ปุ่มจะตกจอ)
  // เนื้อหาเลื่อนได้ ปุ่มปิดอยู่ล่างสุดเสมอ
  showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (sheetContext) => SafeArea(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(sheetContext).size.height * 0.85,
        ),
        child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              english ? help.titleEn : help.title,
              style: Theme.of(sheetContext).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            Flexible(
              child: SingleChildScrollView(
                child: Text.rich(
              TextSpan(
                children: [
                  for (var i = 0; i < parts.length; i++)
                    TextSpan(
                      text: parts[i],
                      style: i.isOdd ? const TextStyle(fontWeight: FontWeight.bold) : null,
                    ),
                ],
              ),
              style: const TextStyle(fontSize: 15, height: 1.6),
                ),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () => Navigator.pop(sheetContext),
                child: Text(english ? 'Got it' : 'เข้าใจแล้ว'),
              ),
            ),
          ],
        ),
      ),
      ),
    ),
  );
}
