import '../../../core/config/data_sources.dart';
import 'guide_article.dart';

// เนื้อหาคู่มือ ตรวจล่าสุด ธ.ค. 2569
// ตัวเลขที่เปลี่ยนทุกปี (วันหมดเขต วงเงิน) ให้เช็กกับหน่วยงานอีกครั้งก่อนใช้

/// คู่มือยื่นภาษีออนไลน์ทีละขั้น
const taxFilingGuide = GuideArticle(
  id: 'tax_filing',
  title: 'ยื่นภาษีออนไลน์',
  titleEn: 'Filing your tax online',
  heading: 'ยื่นภาษีครั้งแรก ทีละขั้น',
  headingEn: 'Your first tax return, step by step',
  sourceLabel: 'ขั้นตอนตามระบบ e-Filing ของกรมสรรพากร',
  sourceLabelEn: 'Based on the Revenue Department e-Filing system',
  sources: [DataSources.revenueDepartment],
  sections: [
    GuideSection(
      title: 'ยื่นเมื่อไร ใครต้องยื่น',
      titleEn: 'When and who',
      points: [
        'ยื่นภาษีของปีที่แล้วช่วง 1 ม.ค. – 31 มี.ค. ถ้ายื่นออนไลน์มักได้ขยายถึงประมาณ 8 เม.ย. (เช็กวันจริงที่เว็บกรมสรรพากรทุกปี)',
        'คนโสดที่มีเงินเดือนทั้งปีเกิน 120,000 บาท ต้องยื่น แม้คำนวณแล้วไม่ต้องเสียภาษีเลยก็ตาม',
        'ถ้าบริษัทหักภาษีไว้ทุกเดือน การยื่นคือโอกาสได้เงินคืน ถ้าไม่ยื่นก็ไม่ได้คืน',
      ],
      pointsEn: [
        'File for the previous year between 1 Jan and 31 Mar. Online filing is usually extended to around 8 Apr (check the exact date on the Revenue Department site each year).',
        'If you are single and earned more than 120,000 baht in salary for the year, you must file, even if you end up owing no tax.',
        'If your employer withheld tax every month, filing is how you get any overpayment back. No filing, no refund.',
      ],
    ),
    GuideSection(
      title: 'ภ.ง.ด.91 กับ ภ.ง.ด.90 ต่างกันยังไง',
      titleEn: 'PND 91 vs PND 90',
      points: [
        'ภ.ง.ด.91: มีรายได้จากเงินเดือนอย่างเดียว (เงินได้ประเภท 40(1)) พนักงานประจำส่วนใหญ่ใช้แบบนี้',
        'ภ.ง.ด.90: มีรายได้อื่นด้วย เช่น งานฟรีแลนซ์ 40(2) ค่าเช่า ขายของ หรือทำงานประจำแล้วรับฟรีแลนซ์เสริม',
        'ไม่ต้องจำ ในระบบ e-Filing ให้ติ๊กประเภทรายได้ที่มี ระบบจะเลือกแบบให้เอง',
      ],
      pointsEn: [
        'PND 91: salary income only (type 40(1)). Most full-time employees use this form.',
        'PND 90: you also have other income, such as freelance work (40(2)), rent, selling things, or a side gig on top of your job.',
        'No need to memorize: tick the income types you have in e-Filing and the system picks the form for you.',
      ],
    ),
    GuideSection(
      title: 'เตรียมก่อนยื่น',
      titleEn: 'What to prepare',
      points: [
        'หนังสือรับรองการหักภาษี ณ ที่จ่าย (50 ทวิ) ขอจาก HR ได้ช่วง ม.ค. – ก.พ. ฟรีแลนซ์ต้องขอจากผู้ว่าจ้างทุกราย',
        'เอกสารลดหย่อน: เบี้ยประกันชีวิต/สุขภาพ กองทุน SSF/RMF/ThaiESG เงินบริจาค (ถ้าบริจาคผ่าน e-Donation ระบบดึงให้อัตโนมัติ)',
        'ประกันและกองทุนต้องแจ้งบริษัทประกัน/บลจ. ว่ายินยอมส่งข้อมูลให้กรมสรรพากร ไม่อย่างนั้นอาจใช้ลดหย่อนไม่ได้',
        'ผูกพร้อมเพย์กับเลขบัตรประชาชนไว้ เงินคืนภาษีจะโอนเข้าบัญชีนั้น',
      ],
      pointsEn: [
        'Withholding tax certificate (50 Tawi). Ask HR for it in Jan–Feb. Freelancers need one from every client.',
        'Deduction documents: life/health insurance premiums, SSF/RMF/ThaiESG funds, donations (donations made through e-Donation are filled in automatically).',
        'For insurance and funds, tell the insurer or fund company you consent to share the data with the Revenue Department, or the deduction may be rejected.',
        'Link PromptPay to your national ID number. Tax refunds are paid to that account.',
      ],
    ),
    GuideSection(
      title: 'ขั้นที่ 1: เข้าสู่ระบบ',
      titleEn: 'Step 1: Log in',
      points: [
        'เข้าเว็บ efiling.rd.go.th หรือแอป RD Smart Tax (เหมาะกับคนที่มีแค่เงินเดือน)',
        'ครั้งแรกให้สมัครสมาชิกด้วยเลขบัตรประชาชน 13 หลัก หรือเข้าสู่ระบบผ่านแอป ThaID',
        'จดรหัสผ่านไว้ให้ดี ปีหน้าใช้บัญชีเดิมได้เลย',
      ],
      pointsEn: [
        'Go to efiling.rd.go.th or use the RD Smart Tax app (good if you only have salary income).',
        'First time: register with your 13-digit national ID, or log in with the ThaID app.',
        'Keep your password safe. You will use the same account next year.',
      ],
    ),
    GuideSection(
      title: 'ขั้นที่ 2: กรอกรายได้จาก 50 ทวิ',
      titleEn: 'Step 2: Enter income from your 50 Tawi',
      intro: 'ระบบมักดึงข้อมูลที่บริษัทส่งไว้มาให้แล้ว หน้าที่เราคือเทียบกับ 50 ทวิ ว่าตรงกัน',
      introEn: 'The system often pre-fills what your employer reported. Your job is to check it against the 50 Tawi.',
      points: [
        'ช่อง "เงินได้ทั้งสิ้น" = ยอด "จำนวนเงินที่จ่าย" ทั้งปีใน 50 ทวิ',
        'ช่อง "ภาษีที่ถูกหัก ณ ที่จ่าย" = ยอด "ภาษีที่หักและนำส่งไว้"',
        'ถ้ามีหลายบริษัทในปีเดียว (เปลี่ยนงาน) ต้องกรอกครบทุกใบ',
        'ส่วนล่างของ 50 ทวิ มีเงินสมทบประกันสังคมและกองทุนสำรองเลี้ยงชีพ เอาไปกรอกในหน้าลดหย่อน',
      ],
      pointsEn: [
        '"Total income" = the yearly "amount paid" on your 50 Tawi.',
        '"Tax withheld" = the "tax withheld and remitted" amount.',
        'If you worked for more than one employer this year, enter every certificate.',
        'The bottom of the 50 Tawi shows social security and provident fund contributions. Enter them on the deductions page.',
      ],
    ),
    GuideSection(
      title: 'ขั้นที่ 3: ใส่ลดหย่อนแล้วตรวจยอด',
      titleEn: 'Step 3: Add deductions and check',
      points: [
        'ลดหย่อนส่วนตัว 60,000 บาท ระบบใส่ให้อัตโนมัติ',
        'ใส่เงินสมทบประกันสังคมที่จ่ายจริงทั้งปี',
        'ก่อนกดยื่น ลองเทียบผลกับหน้า "คำนวณภาษี" ในแอปนี้ ถ้าต่างกันมากให้ย้อนดูว่ากรอกช่องไหนผิด',
      ],
      pointsEn: [
        'The 60,000-baht personal allowance is added automatically.',
        'Enter the social security contributions you actually paid for the year.',
        'Before submitting, compare the result with the "Income tax" calculator in this app. If they differ a lot, check which field went wrong.',
      ],
    ),
    GuideSection(
      title: 'ขั้นที่ 4: ยื่น แล้วรอเงินคืนหรือจ่ายเพิ่ม',
      titleEn: 'Step 4: Submit, then get a refund or pay',
      points: [
        'ถ้าภาษีที่ถูกหักไว้มากกว่าที่ต้องจ่าย ให้เลือก "ขอคืนภาษี" เงินจะโอนเข้าพร้อมเพย์ที่ผูกเลขบัตรประชาชน',
        'ถ้าไม่ติดการตรวจสอบมักได้คืนภายในไม่กี่วันทำการ ถ้าถูกขอเอกสารเพิ่ม ให้อัปโหลดผ่านเมนู D-MyTax ในเว็บกรมสรรพากร',
        'ถ้าต้องจ่ายเพิ่มตั้งแต่ 3,000 บาท ผ่อนจ่ายได้ 3 งวดโดยไม่มีเงินเพิ่ม',
        'เก็บใบยืนยันการยื่น (PDF) ไว้ อาจต้องใช้ตอนกู้เงินหรือขอวีซ่า',
      ],
      pointsEn: [
        'If more tax was withheld than you owe, choose "request refund". It is paid to the PromptPay account linked to your ID number.',
        'If your return is not selected for review, refunds usually arrive within a few working days. If asked for documents, upload them through D-MyTax on the Revenue Department site.',
        'If you owe 3,000 baht or more, you can pay in 3 instalments with no surcharge.',
        'Keep the filing receipt (PDF). You may need it for loans or visa applications.',
      ],
    ),
    GuideSection(
      title: 'พลาดบ่อย',
      titleEn: 'Common mistakes',
      points: [
        'คิดว่าเงินเดือนน้อยไม่ต้องยื่น ทั้งที่รายได้ทั้งปีเกินเกณฑ์',
        'ลืมกรอก 50 ทวิ จากงานพาร์ตไทม์หรือฟรีแลนซ์',
        'ยื่นเลยกำหนด: มีค่าปรับ และถ้ามีภาษีค้างจะโดนเงินเพิ่ม 1.5% ต่อเดือน',
      ],
      pointsEn: [
        'Assuming a small salary means no filing, when the yearly total is over the threshold.',
        'Forgetting a 50 Tawi from part-time or freelance work.',
        'Filing late: there is a fine, and unpaid tax carries a 1.5% monthly surcharge.',
      ],
    ),
  ],
  tip: 'สงสัยเรื่องภาษี โทรศูนย์สารนิเทศสรรพากร 1161',
  tipEn: 'Questions about tax? Call the Revenue Department hotline 1161.',
  actions: [
    GuideAction('/tax', 'คำนวณภาษีก่อนยื่น', 'Calculate your tax first'),
    GuideAction('/tax-deduction', 'วางแผนลดหย่อน', 'Plan deductions'),
    GuideAction('/links', 'ลิงก์ยื่นภาษีและแอปทางการ', 'Official filing links'),
  ],
);

/// สิทธิประกันสังคมมาตรา 33 ที่ใช้ได้จริง
const socialSecurityBenefitsGuide = GuideArticle(
  id: 'sso_benefits',
  title: 'สิทธิประกันสังคม',
  titleEn: 'Social security benefits',
  heading: 'จ่ายประกันสังคมทุกเดือน ใช้สิทธิอะไรได้บ้าง',
  headingEn: 'You pay every month. Here is what you get',
  sourceLabel: 'สิทธิผู้ประกันตนมาตรา 33 ตรวจล่าสุด ธ.ค. 2569',
  sourceLabelEn: 'Section 33 benefits, last checked Dec 2026',
  sources: [DataSources.socialSecurityOffice],
  sections: [
    GuideSection(
      title: 'เริ่มจากโหลดแอป',
      titleEn: 'Start with the app',
      points: [
        'โหลดแอป SSO Plus (เดิมชื่อ SSO Connect) หรือ LINE @ssothai ลงทะเบียนด้วยเลขบัตรประชาชน',
        'ดูได้ว่าโรงพยาบาลของเราคือที่ไหน และบริษัทส่งเงินสมทบให้ครบทุกเดือนไหม',
        'ถ้าสลิปหักเงินแต่ในแอปไม่มียอดส่ง แจ้งสำนักงานประกันสังคม สายด่วน 1506',
      ],
      pointsEn: [
        'Install SSO Plus (formerly SSO Connect) or add LINE @ssothai and register with your national ID.',
        'See your registered hospital and whether your employer has paid your contributions every month.',
        'If your payslip shows a deduction but the app shows no payment, report it to the Social Security Office hotline 1506.',
      ],
    ),
    GuideSection(
      title: 'รักษาพยาบาล',
      titleEn: 'Medical care',
      intro: 'ใช้สิทธิได้เมื่อส่งเงินสมทบครบ 3 เดือนภายใน 15 เดือนก่อนรักษา',
      introEn: 'Available once you have paid 3 months of contributions within the 15 months before treatment.',
      points: [
        'รักษาฟรีที่โรงพยาบาลตามสิทธิ ยื่นบัตรประชาชนบอกว่าใช้สิทธิประกันสังคม',
        'ฉุกเฉินเข้าโรงพยาบาลที่ใกล้ที่สุดได้ แล้วแจ้งใช้สิทธิประกันสังคม',
        'ตรวจสุขภาพประจำปีฟรีที่โรงพยาบาลตามสิทธิ รายการตรวจขึ้นกับอายุ ถามที่แผนกประกันสังคมของโรงพยาบาล',
      ],
      pointsEn: [
        'Free treatment at your registered hospital. Show your ID card and say you are using social security.',
        'In an emergency, go to the nearest hospital and tell them you are covered by social security.',
        'Free annual health check at your registered hospital. Tests depend on age; ask the hospital social security desk.',
      ],
    ),
    GuideSection(
      title: 'ทำฟัน',
      titleEn: 'Dental care',
      points: [
        'คลินิก/โรงพยาบาลเอกชนที่ร่วมโครงการ: อุดฟัน ขูดหินปูน ถอนฟัน วงเงิน 900 บาทต่อปี ไม่ต้องสำรองจ่าย',
        'โรงพยาบาลรัฐ: ทำฟันพื้นฐานได้โดยไม่จำกัดวงเงิน 900 บาท',
        'ผ่าฟันคุดแยกวงเงินต่างหาก ไม่กินวงเงิน 900 บาท (ตั้งแต่ 1 พ.ค. 2569)',
        'วงเงินรายปีไม่สะสม ใช้ให้ทันก่อนสิ้นปี',
      ],
      pointsEn: [
        'Participating private clinics/hospitals: fillings, scaling and extractions up to 900 baht a year, no upfront payment.',
        'Government hospitals: basic dental care without the 900-baht cap.',
        'Wisdom tooth surgery has its own budget and no longer uses the 900 baht (since 1 May 2026).',
        'The yearly budget does not roll over, so use it before the year ends.',
      ],
    ),
    GuideSection(
      title: 'เปลี่ยนโรงพยาบาล',
      titleEn: 'Changing hospital',
      points: [
        'เปลี่ยนประจำปีได้ปีละครั้ง ช่วงประมาณกลาง ธ.ค. – 31 มี.ค. ผ่านแอปหรือเว็บ sso.go.th',
        'เลือกโรงพยาบาลใกล้ที่พักหรือที่ทำงาน ในจังหวัดที่ทำงานหรือที่อยู่',
        'ถ้าย้ายงานหรือย้ายบ้าน เปลี่ยนนอกช่วงนี้ได้',
      ],
      pointsEn: [
        'You can change once a year, roughly mid-December to 31 March, in the app or at sso.go.th.',
        'Choose a hospital near your home or office, in the province where you live or work.',
        'If you change jobs or move house, you can change outside that window.',
      ],
    ),
    GuideSection(
      title: 'เงินที่ได้ในกรณีอื่น',
      titleEn: 'Other cash benefits',
      points: [
        'ว่างงาน (ลาออก/ถูกเลิกจ้าง): ได้เงินทดแทนเมื่อส่งเงินสมทบครบ 6 เดือนใน 15 เดือน',
        'คลอดบุตร สงเคราะห์บุตร ทุพพลภาพ และเสียชีวิต',
        'ชราภาพ: ได้บำเหน็จหรือบำนาญเมื่ออายุ 55 ปีและออกจากงาน',
      ],
      pointsEn: [
        'Unemployment (resigned or laid off): paid once you have 6 months of contributions within 15 months.',
        'Maternity, child allowance, disability and death benefits.',
        'Old age: a lump sum or pension from age 55 once you stop working.',
      ],
    ),
    GuideSection(
      title: 'ถ้าออกจากงาน',
      titleEn: 'If you leave your job',
      points: [
        'ยังรักษาพยาบาลได้ต่ออีก 6 เดือนหลังออกจากงาน',
        'ขึ้นทะเบียนว่างงานภายใน 30 วัน เพื่อรับเงินทดแทน',
        'ถ้าส่งเงินสมทบมาแล้ว 12 เดือนขึ้นไป สมัครมาตรา 39 ภายใน 6 เดือนเพื่อรักษาสิทธิต่อได้',
      ],
      pointsEn: [
        'Medical cover continues for 6 months after you leave.',
        'Register as unemployed within 30 days to receive the benefit.',
        'If you have paid for 12 months or more, apply for Section 39 within 6 months to keep your cover.',
      ],
    ),
  ],
  tip: 'สายด่วนประกันสังคม 1506',
  tipEn: 'Social Security Office hotline: 1506',
  actions: [
    GuideAction('/social-security', 'คำนวณเงินสมทบ', 'Calculate contributions'),
    GuideAction('/tools/unemployment', 'คำนวณเงินทดแทนว่างงาน', 'Unemployment benefit calculator'),
  ],
);

/// ช่วงทดลองงาน
const probationGuide = GuideArticle(
  id: 'probation',
  title: 'ช่วงทดลองงาน',
  titleEn: 'Probation period',
  heading: 'ทดลองงานยังไงให้ผ่าน และรู้สิทธิตัวเอง',
  headingEn: 'Passing probation and knowing your rights',
  sourceLabel: 'พ.ร.บ.คุ้มครองแรงงาน พ.ศ. 2541 มาตรา 17, 17/1, 118',
  sourceLabelEn: 'Labour Protection Act B.E. 2541, sections 17, 17/1, 118',
  sources: [DataSources.laborProtection],
  sections: [
    GuideSection(
      title: 'ทดลองงาน = ลูกจ้างเต็มตัว',
      titleEn: 'On probation, you are still an employee',
      points: [
        'กฎหมายไม่มีสถานะพิเศษสำหรับคนทดลองงาน ได้ค่าจ้างขั้นต่ำ ค่า OT วันหยุด และประกันสังคมเหมือนพนักงานคนอื่น',
        'ลาป่วยได้ตามจริง ได้ค่าจ้างไม่เกิน 30 วันทำงานต่อปี',
        'สัญญาทดลองงานถือเป็นสัญญาไม่มีกำหนดเวลา (มาตรา 17) ผ่านโปรแล้วไม่ต้องเซ็นสัญญาใหม่ก็เป็นพนักงานต่อ',
      ],
      pointsEn: [
        'The law gives probation no special status. You get minimum wage, overtime, holidays and social security like everyone else.',
        'You may take sick leave as needed, paid for up to 30 working days a year.',
        'A probation contract counts as an open-ended contract (section 17). Once you pass, you stay on without a new contract.',
      ],
    ),
    GuideSection(
      title: 'ทำไมหลายที่ทดลองงาน 119 วัน',
      titleEn: 'Why so many companies use 119 days',
      points: [
        'ทำงานติดต่อกันครบ 120 วันขึ้นไปแล้วถูกเลิกจ้างโดยไม่ได้ทำผิด ต้องได้ค่าชดเชยอย่างน้อย 30 วัน (มาตรา 118)',
        'บริษัทจึงมักประเมินให้จบก่อนวันที่ 120',
        'การ "ขยายเวลาทดลองงาน" ไม่ได้หยุดนับวัน ถ้าทำงานเกิน 120 วันแล้วถูกเลิกจ้าง ก็มีสิทธิได้ค่าชดเชย',
      ],
      pointsEn: [
        'If you have worked 120 days or more and are dismissed without misconduct, you get at least 30 days\' pay as severance (section 118).',
        'So companies tend to finish the review before day 120.',
        '"Extending probation" does not stop the clock. If you are dismissed after 120 days, severance still applies.',
      ],
    ),
    GuideSection(
      title: 'ถ้าไม่ผ่านโปร',
      titleEn: 'If you do not pass',
      points: [
        'บริษัทต้องบอกเลิกจ้างล่วงหน้าเป็นหนังสือ ภายในหรือก่อนวันจ่ายเงินเดือนงวดหนึ่ง ให้มีผลในงวดถัดไป',
        'ถ้าให้ออกทันทีโดยไม่บอกล่วงหน้า ต้องจ่ายค่าจ้างแทนการบอกกล่าวล่วงหน้าในวันที่ให้ออก (มาตรา 17/1)',
        'ข้อยกเว้นคือทำผิดร้ายแรงตามมาตรา 119 เช่น ทุจริต ขาดงาน 3 วันติดโดยไม่มีเหตุผล',
        'ถ้าคิดว่าไม่ได้รับเงินตามสิทธิ ปรึกษากรมสวัสดิการและคุ้มครองแรงงาน สายด่วน 1546',
      ],
      pointsEn: [
        'The employer must give written notice on or before a pay date, taking effect on the next pay date.',
        'If they let you go immediately without notice, they must pay wages in lieu of notice on your last day (section 17/1).',
        'The exception is serious misconduct under section 119, such as dishonesty or 3 consecutive days absent without reason.',
        'If you think you were not paid what you are owed, contact the Department of Labour Protection and Welfare, hotline 1546.',
      ],
    ),
    GuideSection(
      title: 'ทำยังไงให้ผ่านโปร',
      titleEn: 'How to pass',
      points: [
        'สัปดาห์แรก ถามหัวหน้าตรงๆ ว่าวัดผลการทดลองงานจากอะไร ต้องทำอะไรให้ได้ภายใน 30/60/90 วัน',
        'ขอนัดคุยฟีดแบ็กกลางทาง (ประมาณวันที่ 45–60) จะได้แก้ทันก่อนประเมินจริง',
        'จดสิ่งที่ทำสำเร็จทุกสัปดาห์ ใช้ตอนประเมินและตอนเขียนเรซูเม่',
        'มาตรงเวลา ตอบข้อความงานไว ติดตรงไหนรีบถาม ดีกว่าเงียบแล้วงานพลาด',
      ],
      pointsEn: [
        'In week one, ask your manager directly how probation is assessed and what you should achieve in 30/60/90 days.',
        'Ask for a mid-point feedback chat (around day 45–60) so you can fix things before the real review.',
        'Note your achievements every week. Use them in the review and in your resume.',
        'Be on time, reply to work messages promptly, and ask early when stuck rather than staying quiet.',
      ],
    ),
    GuideSection(
      title: 'เก็บหลักฐานไว้',
      titleEn: 'Keep records',
      points: [
        'สำเนาสัญญาจ้าง สลิปเงินเดือน และอีเมลเรื่องผลประเมิน',
        'ถ้าถูกเลิกจ้าง ขอหนังสือเลิกจ้างและหนังสือรับรองการทำงาน',
      ],
      pointsEn: [
        'Copies of your contract, payslips and any emails about your review.',
        'If you are let go, ask for the termination letter and an employment certificate.',
      ],
    ),
  ],
  tip: 'ข้อมูลนี้เป็นภาพรวมของกฎหมาย ไม่ใช่คำปรึกษาทางกฎหมาย ถ้ามีข้อพิพาทจริงให้ปรึกษาสายด่วน 1546 หรือทนายความ',
  tipEn: 'This is a general overview of the law, not legal advice. For a real dispute, call 1546 or consult a lawyer.',
  actions: [
    GuideAction('/labor', 'เปิดกฎหมายแรงงาน', 'Open labor law'),
    GuideAction('/email-templates', 'อีเมลขอฟีดแบ็ก/คุยกับหัวหน้า', 'Emails to your manager'),
  ],
);


/// ลาออกและเปลี่ยนงาน
const resigningGuide = GuideArticle(
  id: 'resigning',
  title: 'ลาออกและเปลี่ยนงาน',
  titleEn: 'Resigning and changing jobs',
  heading: 'ลาออกให้เรียบร้อย ไม่เสียสิทธิ',
  headingEn: 'Leaving a job without losing out',
  sourceLabel: 'พ.ร.บ.คุ้มครองแรงงาน มาตรา 17, 67 และข้อมูลประกันสังคม',
  sourceLabelEn: 'Labour Protection Act sections 17 and 67, and social security rules',
  sources: [DataSources.laborProtection, DataSources.socialSecurityOffice],
  sections: [
    GuideSection(
      title: 'แจ้งล่วงหน้าเท่าไร',
      titleEn: 'How much notice',
      points: [
        'ตามกฎหมาย ลูกจ้างที่ลาออกต้องแจ้งเป็นหนังสือก่อนหรือในวันจ่ายเงินเดือนงวดหนึ่ง ให้มีผลในงวดถัดไป (ประมาณ 1 เดือน)',
        'หลายบริษัทเขียนในสัญญาว่าต้องแจ้ง 30 วัน ดูสัญญาของตัวเองแล้วทำตามนั้น',
        'การลาออกไม่ต้องรอให้บริษัทอนุมัติ แต่ถ้าออกทันทีโดยไม่แจ้ง แล้วบริษัทพิสูจน์ได้ว่าเสียหาย อาจถูกฟ้องเรียกค่าเสียหายได้',
      ],
      pointsEn: [
        'By law, an employee resigning must give written notice on or before a pay date, taking effect on the next pay date (about one month).',
        'Many contracts ask for 30 days. Check yours and follow it.',
        'Your resignation does not need approval, but if you leave immediately without notice and the employer can prove a loss, they may sue for damages.',
      ],
    ),
    GuideSection(
      title: 'บอกยังไงให้ดูเป็นมืออาชีพ',
      titleEn: 'Doing it professionally',
      points: [
        'บอกหัวหน้าด้วยตัวเองก่อน แล้วค่อยส่งจดหมายหรืออีเมลลาออกเป็นหลักฐาน',
        'ระบุวันทำงานวันสุดท้ายให้ชัด',
        'ทำเอกสารส่งต่องาน (handover) ให้คนที่มารับช่วง',
        'อย่าเพิ่งบอกเพื่อนร่วมงานหรือโพสต์ก่อนหัวหน้ารู้',
      ],
      pointsEn: [
        'Tell your manager in person first, then send a resignation letter or email as a record.',
        'State your last working day clearly.',
        'Write a handover document for whoever takes over your work.',
        'Do not tell colleagues or post about it before your manager knows.',
      ],
    ),
    GuideSection(
      title: 'ขอก่อนวันสุดท้าย',
      titleEn: 'Ask for these before your last day',
      points: [
        'หนังสือรับรองการทำงาน: นายจ้างต้องออกให้เมื่อสัญญาจ้างสิ้นสุด ใช้ตอนสมัครงานใหม่',
        '50 ทวิ ของรายได้ปีนี้ เอาไว้ยื่นภาษีรวมกับที่ทำงานใหม่',
        'ถามวันจ่ายเงินเดือนงวดสุดท้าย และค่าจ้างวันพักร้อนที่ยังไม่ได้ใช้',
        'ถ้าแจ้งลาออกถูกต้องและยังมีวันพักร้อนสะสมเหลือ นายจ้างต้องจ่ายค่าจ้างแทนวันที่ไม่ได้ใช้ (มาตรา 67)',
      ],
      pointsEn: [
        'Employment certificate: your employer must issue one when the contract ends. New employers often ask for it.',
        'Your 50 Tawi for this year, to file tax together with your new job.',
        'Ask when your final pay arrives and about pay for unused annual leave.',
        'If you gave proper notice and still have accumulated annual leave, the employer must pay for the unused days (section 67).',
      ],
    ),
    GuideSection(
      title: 'กองทุนสำรองเลี้ยงชีพ (PVD)',
      titleEn: 'Provident fund (PVD)',
      intro: 'ถ้าบริษัทมี PVD เลือกได้ประมาณนี้ เงื่อนไขแต่ละกองทุนต่างกัน ถาม HR ก่อน',
      introEn: 'If your company has a provident fund, these are the usual choices. Rules differ by fund, so ask HR.',
      points: [
        'เงินสะสมส่วนของเราได้คืนเต็ม ส่วนเงินสมทบของนายจ้างได้มากน้อยตามอายุงานและข้อบังคับกองทุน (อยู่ไม่ถึง 1 ปีอาจไม่ได้เลย)',
        'ถ้าถอนออกมาตอนอายุงานยังไม่ถึง 5 ปี เงินสมทบนายจ้างและผลประโยชน์ต้องนำไปรวมเสียภาษีปลายปี',
        'ไม่อยากเสียภาษี: โอนไปกองทุนของที่ทำงานใหม่ คงเงินไว้ในกองทุนเดิม (ถ้ากองทุนอนุญาต) หรือโอนไป RMF for PVD',
      ],
      pointsEn: [
        'Your own contributions come back in full. How much of the employer\'s share you get depends on your years of service and the fund rules (under 1 year may mean none).',
        'If you withdraw with under 5 years of service, the employer\'s contributions and returns are taxed with your yearly income.',
        'To avoid that tax: move it to your new employer\'s fund, leave it in the old fund (if allowed), or transfer it to an RMF for PVD.',
      ],
    ),
    GuideSection(
      title: 'ประกันสังคมช่วงว่างงาน',
      titleEn: 'Social security between jobs',
      points: [
        'ใช้สิทธิรักษาพยาบาลต่อได้อีก 6 เดือน',
        'ยังไม่มีงานใหม่ ขึ้นทะเบียนว่างงานภายใน 30 วัน ลาออกเองได้ 30% ของค่าจ้าง สูงสุด 90 วัน',
        'ได้งานใหม่แล้ว บริษัทใหม่จะแจ้งเข้าประกันสังคมให้ เช็กในแอปว่าย้ายนายจ้างแล้ว และเลือกโรงพยาบาลใกล้ที่ทำงานใหม่',
      ],
      pointsEn: [
        'Medical cover continues for 6 months.',
        'No new job yet? Register as unemployed within 30 days. If you resigned, you get 30% of your wage for up to 90 days.',
        'Got a new job? Your new employer registers you. Check the app shows the new employer and pick a hospital near your new office.',
      ],
    ),
  ],
  tip: 'อย่าลาออกก่อนได้สัญญาจ้างที่ใหม่เป็นลายลักษณ์อักษร และเผื่อเงินสำรองไว้อย่างน้อย 1–2 เดือนเผื่อเงินเดือนงวดแรกที่ใหม่ออกช้า',
  tipEn: 'Do not resign before you have the new contract in writing, and keep 1–2 months of savings in case your first salary at the new job arrives late.',
  actions: [
    GuideAction('/email-templates', 'เทมเพลตจดหมายลาออก', 'Resignation letter template'),
    GuideAction('/tools/unemployment', 'คำนวณเงินทดแทนว่างงาน', 'Unemployment benefit calculator'),
    GuideAction('/tools/offers', 'เปรียบเทียบข้อเสนองาน', 'Compare job offers'),
  ],
);

/// รู้ทันมิจฉาชีพ
const scamGuide = GuideArticle(
  id: 'scams',
  title: 'รู้ทันมิจฉาชีพ',
  titleEn: 'Avoiding scams',
  heading: 'กลโกงที่ชอบหลอกเด็กจบใหม่',
  headingEn: 'Scams that target new graduates',
  sourceLabel: 'คำแนะนำจากศูนย์ AOC 1441 และสำนักงานตำรวจแห่งชาติ',
  sourceLabelEn: 'Advice from the AOC 1441 center and the Royal Thai Police',
  sources: [DataSources.policeOnline],
  sections: [
    GuideSection(
      title: 'งานหลอก',
      titleEn: 'Fake jobs',
      points: [
        '"งานง่าย รายได้สูง" ทำที่บ้าน กดไลก์ รีวิวสินค้า แล้วได้เงิน ช่วงแรกจ่ายจริง ต่อมาให้โอนเงิน "ลงทุน" เพื่อปลดล็อกงานใหญ่',
        'ให้โอนค่าอบรม ค่าชุด ค่าประกัน หรือค่าเปิดบัญชีก่อนเริ่มงาน งานจริงไม่เก็บเงินคนสมัคร',
        'ชวนไปทำงานต่างประเทศ ออกค่าตั๋วให้ เงินเดือนสูงมาก แต่ไม่มีสัญญาจ้างชัดเจน อาจถูกพาไปทำงานแก๊งคอลเซ็นเตอร์',
        'ติดต่อแค่ทาง LINE หรือ Telegram ไม่มีชื่อบริษัทหรือที่อยู่ที่เช็กได้',
      ],
      pointsEn: [
        '"Easy work, high pay" from home: liking posts or writing reviews for money. Early tasks pay out, then you are asked to "invest" to unlock bigger tasks.',
        'Being asked to pay for training, uniforms, a deposit or opening an account before you start. Real employers do not charge applicants.',
        'Overseas jobs with free tickets and very high pay but no clear contract. Some lead to forced work in call-center scam gangs.',
        'Contact only through LINE or Telegram, with no company name or address you can verify.',
      ],
    ),
    GuideSection(
      title: 'บัญชีม้า',
      titleEn: 'Money mule accounts',
      points: [
        'ห้ามเปิดบัญชี ให้ยืม หรือขายบัญชีธนาคาร/ซิมการ์ดให้คนอื่นใช้ แม้จะได้ค่าตอบแทน',
        'เจ้าของบัญชีมีความผิดตามกฎหมายเอง ทั้งโทษจำคุกและปรับ และบัญชีจะถูกอายัด',
        'ไม่ให้ใครยืมแอปธนาคาร รหัส OTP หรือถ่ายรูปบัตรประชาชนคู่หน้าเพื่อ "สมัครงาน"',
      ],
      pointsEn: [
        'Never open, lend or sell a bank account or SIM card for someone else to use, even for payment.',
        'The account owner commits a crime, with possible jail time and fines, and the account gets frozen.',
        'Do not share your banking app, OTP codes, or a selfie holding your ID card "for a job application".',
      ],
    ),
    GuideSection(
      title: 'แอบอ้างหน่วยงาน',
      titleEn: 'Impersonating officials',
      points: [
        'โทรมาอ้างเป็นตำรวจ ไปรษณีย์ กรมสรรพากร หรือประกันสังคม บอกว่ามีพัสดุผิดกฎหมาย หรือจะได้เงินคืน',
        'หน่วยงานรัฐไม่ให้โอนเงินเพื่อ "ตรวจสอบ" และไม่ส่งลิงก์ให้ติดตั้งแอปทาง SMS หรือ LINE',
        'เงินคืนภาษีโอนเข้าพร้อมเพย์ที่ผูกเลขบัตรประชาชนเอง ไม่ต้องกดลิงก์ใดๆ',
        'สงสัยให้วางสายแล้วโทรกลับเบอร์ทางการของหน่วยงานนั้นเอง',
      ],
      pointsEn: [
        'Callers claiming to be police, the post office, the Revenue Department or social security, saying you have an illegal parcel or a refund waiting.',
        'Government agencies never ask you to transfer money "for checking" and do not send app-install links by SMS or LINE.',
        'Tax refunds go straight to your PromptPay linked to your ID number. No link is needed.',
        'If in doubt, hang up and call the agency\'s official number yourself.',
      ],
    ),
    GuideSection(
      title: 'ถ้าโดนหลอกแล้ว',
      titleEn: 'If you have been scammed',
      intro: 'ยิ่งแจ้งเร็ว ยิ่งมีโอกาสระงับบัญชีคนร้ายได้ทัน',
      introEn: 'The sooner you report, the better the chance of freezing the scammer\'s account.',
      points: [
        'โทรสายด่วน AOC 1441 ได้ตลอด 24 ชั่วโมง เพื่อขอระงับบัญชีปลายทาง',
        'แจ้งความออนไลน์ที่ thaipoliceonline.go.th เท่านั้น',
        'ระวังเพจหรือ LINE ปลอมที่อ้างว่าช่วยตามเงินคืน ศูนย์ AOC ติดต่อผ่านเบอร์ 1441 อย่างเดียว',
        'โทรแจ้งธนาคารของตัวเองด้วย และเก็บหลักฐาน: สลิป แชต เบอร์โทร ลิงก์',
      ],
      pointsEn: [
        'Call the AOC hotline 1441 (24 hours) to freeze the receiving account.',
        'File a police report online only at thaipoliceonline.go.th.',
        'Beware of fake pages or LINE accounts offering to recover your money. The AOC center only uses the 1441 hotline.',
        'Also call your own bank, and keep evidence: transfer slips, chats, phone numbers, links.',
      ],
    ),
  ],
  tip: 'ก่อนสมัครงาน ค้นชื่อบริษัทในระบบของกรมพัฒนาธุรกิจการค้า (DBD DataWarehouse) ว่าจดทะเบียนจริงไหม และดูรีวิวจากคนที่เคยทำงาน',
  tipEn: 'Before applying, look the company up in the Department of Business Development database (DBD DataWarehouse) to confirm it is registered, and read reviews from past employees.',
  actions: [
    GuideAction('/links', 'ลิงก์และแอปทางการ', 'Official links'),
  ],
);

/// เช่าหอ/คอนโดครั้งแรก
const rentingGuide = GuideArticle(
  id: 'renting',
  title: 'เช่าห้องครั้งแรก',
  titleEn: 'First-time renting',
  heading: 'เช่าหอ / อพาร์ตเมนต์ / คอนโดครั้งแรก',
  headingEn: 'Renting your first room or condo',
  sourceLabel: 'ประกาศ สคบ. เรื่องสัญญาเช่าอาคารเพื่ออยู่อาศัย พ.ศ. 2568',
  sourceLabelEn: 'OCPB notice on residential lease contracts, 2025',
  sources: [DataSources.consumerProtection],
  sections: [
    GuideSection(
      title: 'สิทธิของผู้เช่าที่ควรรู้',
      titleEn: 'Your rights as a tenant',
      intro: 'ใช้กับผู้ให้เช่าที่มีห้อง/บ้าน/คอนโดให้เช่าตั้งแต่ 3 หน่วยขึ้นไป '
          '(มีผลตั้งแต่ 4 ก.ย. 2568) ยกเว้นหอพักตาม พ.ร.บ.หอพักและโรงแรม ซึ่งมีกฎหมายของตัวเอง',
      introEn: 'Applies to landlords renting out 3 or more units (from 4 Sep 2025). '
          'Dormitories under the Dormitory and Hotel Acts have their own rules.',
      points: [
        'ค่าน้ำค่าไฟต้องคิดตามอัตราที่การประปาและการไฟฟ้าเรียกเก็บจริง เก็บแพงกว่านั้นผิดกฎหมาย',
        'ใบแจ้งหนี้ต้องแสดงจำนวนหน่วยและราคาต่อหน่วย ให้ผู้เช่าตรวจสอบได้',
        'ระหว่างสัญญา ห้ามขึ้นค่าเช่าหรือค่าบริการ ถ้าสัญญาไม่ได้เขียนไว้ก่อน',
        'เจ้าของห้ามเข้าห้องโดยไม่ได้รับอนุญาตหรือไม่แจ้งล่วงหน้า ยกเว้นเหตุฉุกเฉิน เช่น ไฟไหม้ น้ำรั่ว',
        'ความเสื่อมจากการใช้งานปกติเป็นหน้าที่เจ้าของซ่อม หักเงินประกันไม่ได้',
        'สิ้นสุดสัญญาแล้วถ้าไม่มีค้างค่าเช่าหรือความเสียหาย ต้องคืนเงินประกันภายใน 7 วัน',
        'ถ้าผู้เช่าทำผิดสัญญา เจ้าของต้องแจ้งเป็นหนังสือให้แก้ไขก่อน จะไล่ออกด้วยปากเปล่าทันทีไม่ได้',
      ],
      pointsEn: [
        'Water and electricity must be charged at the rates the utilities actually charge. Charging more is illegal.',
        'Bills must show the units used and the price per unit so you can check them.',
        'Rent and service fees cannot be raised during the contract unless the contract already says so.',
        'The landlord may not enter your room without permission or notice, except in emergencies such as fire or leaks.',
        'Normal wear and tear is the landlord\'s to repair and cannot be taken from your deposit.',
        'When the contract ends with no unpaid rent or damage, the deposit must be returned within 7 days.',
        'If you break the contract, the landlord must first ask you in writing to fix it. They cannot evict you on the spot verbally.',
      ],
    ),
    GuideSection(
      title: 'ก่อนเซ็นสัญญา',
      titleEn: 'Before you sign',
      points: [
        'ไปดูห้องจริง เปิดน้ำ เปิดไฟ ลองแอร์ ดูความชื้น เสียงรบกวน และสัญญาณมือถือ',
        'ถามค่าใช้จ่ายทั้งหมด: ค่าเช่า ค่าน้ำ ค่าไฟ ค่าส่วนกลาง อินเทอร์เน็ต ที่จอดรถ ค่าทำความสะอาดตอนย้ายออก',
        'อ่านสัญญาให้ครบ: ระยะเวลาเช่า เงินประกัน วันจ่ายค่าเช่า ค่าปรับ การบอกเลิกก่อนครบสัญญา กฎเลี้ยงสัตว์/สูบบุหรี่',
        'ขอสำเนาสัญญาที่เซ็นแล้วเก็บไว้ 1 ชุด',
        'ระวังมิจฉาชีพ: อย่าโอนมัดจำก่อนเห็นห้องจริงและเจอเจ้าของหรือผู้ดูแล',
      ],
      pointsEn: [
        'Visit in person: run the taps, switch on the lights, try the air-con, and check for damp, noise and phone signal.',
        'Ask about every cost: rent, water, electricity, common fees, internet, parking and move-out cleaning.',
        'Read the whole contract: length, deposit, rent due date, penalties, early termination, pet and smoking rules.',
        'Keep a copy of the signed contract.',
        'Watch for scams: never transfer a deposit before seeing the room and meeting the owner or manager.',
      ],
    ),
    GuideSection(
      title: 'วันย้ายเข้า',
      titleEn: 'Moving in',
      points: [
        'ถ่ายรูป/วิดีโอทุกมุมของห้องและเฟอร์นิเจอร์ พร้อมวันที่ ไว้เป็นหลักฐานตอนย้ายออก',
        'จดเลขมิเตอร์น้ำไฟวันแรก',
        'ทำรายการของในห้อง (inventory) ให้เจ้าของเซ็นรับทราบ',
      ],
      pointsEn: [
        'Take dated photos or video of every corner and all furniture, as evidence for move-out.',
        'Note the water and electricity meter readings on day one.',
        'Make an inventory of items in the room and have the landlord sign it.',
      ],
    ),
    GuideSection(
      title: 'ตอนย้ายออก',
      titleEn: 'Moving out',
      points: [
        'แจ้งย้ายออกล่วงหน้าตามที่สัญญากำหนด เป็นลายลักษณ์อักษร (แชตหรืออีเมลก็ได้ เก็บหลักฐานไว้)',
        'ตรวจห้องพร้อมเจ้าของ เทียบกับรูปวันย้ายเข้า',
        'ถ้าถูกหักเงินประกัน ขอให้แสดงหลักฐานค่าซ่อมที่ชัดเจน',
        'ถ้าไม่ได้เงินประกันคืนตามกำหนด ร้องเรียน สคบ. สายด่วน 1166',
      ],
      pointsEn: [
        'Give notice in writing as the contract requires (chat or email is fine, keep a record).',
        'Inspect the room with the landlord and compare it with your move-in photos.',
        'If money is taken from your deposit, ask for clear proof of repair costs.',
        'If your deposit is not returned on time, complain to the OCPB hotline 1166.',
      ],
    ),
  ],
  tip: 'เตรียมเงินก้อนแรก\n'
      'ตอนทำสัญญามักต้องจ่ายเงินประกันและค่าเช่าล่วงหน้ารวมกันหลายเดือน '
      'บวกค่าย้ายของ เตรียมเงินก้อนไว้ก่อนได้เงินเดือนแรก '
      'แล้วลองใส่ค่าห้องในหน้า "ค่าครองชีพในเมือง" ว่าไม่เกิน 30% ของรายได้',
  tipEn: 'Have cash ready\n'
      'Signing usually means paying a deposit plus rent in advance, often several months together, '
      'plus moving costs. Save this before your first salary, then check in "Cost of living" '
      'that rent is no more than 30% of your income.',
  actions: [
    GuideAction('/tools/living', 'เปิดค่าครองชีพในเมือง', 'Open cost of living'),
  ],
);

/// ทำงานราชการ: ประเภทการจ้าง สวัสดิการ และวิธีเข้ารับราชการ
const governmentJobsGuide = GuideArticle(
  id: 'government_jobs',
  title: 'ทำงานราชการ',
  titleEn: 'Working for the government',
  heading: 'ทำงานรัฐ ได้อะไรบ้าง ต่างจากเอกชนยังไง',
  headingEn: 'Government jobs: what you get and how they differ',
  sourceLabel: 'พ.ร.บ.ประกันสังคม มาตรา 4, ระเบียบสำนักนายกฯ ว่าด้วยพนักงานราชการ พ.ศ. 2547, พ.ร.ฎ.เงินสวัสดิการเกี่ยวกับการรักษาพยาบาล พ.ศ. 2553, ประกาศสำนักงาน ก.พ.',
  sourceLabelEn: 'Social Security Act s.4, PM Office Regulation on Government Employees 2004, Royal Decree on Medical Benefits 2010, OCSC announcements',
  sources: [
    DataSources.ocscJobs,
    DataSources.comptrollerGeneral,
    DataSources.gpf,
    DataSources.socialSecurityAct,
  ],
  sections: [
    GuideSection(
      title: 'ทำงานรัฐมีหลายแบบ สวัสดิการไม่เหมือนกัน',
      titleEn: 'There are several kinds of government job',
      intro: 'ก่อนรับงาน ดูให้ชัดว่าตำแหน่งเป็นแบบไหน เพราะกำหนดว่าได้สวัสดิการข้าราชการหรือประกันสังคม',
      introEn: 'Before you accept, check which type the position is. It decides whether you get civil-servant benefits or social security.',
      points: [
        'ข้าราชการ: บรรจุเป็นข้าราชการ ใช้สวัสดิการข้าราชการ ไม่อยู่ในประกันสังคม (พ.ร.บ.ประกันสังคม มาตรา 4 (1))',
        'พนักงานราชการ: ทำสัญญาจ้างกับส่วนราชการเป็นช่วง ๆ แล้วต่อสัญญา ตามระเบียบสำนักนายกฯ ว่าด้วยพนักงานราชการ พ.ศ. 2547 ไม่อยู่ในข้อยกเว้นของมาตรา 4 จึงต้องอยู่ในประกันสังคม',
        'ลูกจ้างชั่วคราวของราชการ: ต้องอยู่ในประกันสังคม เพราะมาตรา 4 (1) ที่แก้ไขเมื่อปี 2558 ยกเว้นไว้แค่ข้าราชการกับลูกจ้างประจำ',
        'รัฐวิสาหกิจและพนักงานมหาวิทยาลัย: แต่ละแห่งมีระเบียบสวัสดิการของตัวเอง ถามฝ่ายบุคคลก่อนเซ็นสัญญา',
      ],
      pointsEn: [
        'Civil servant (kharatchakan): a permanent appointment with civil-servant benefits, outside social security (Social Security Act s.4(1)).',
        'Government employee (phanakngan ratchakan): hired on fixed-term contracts that are renewed, under the 2004 PM Office regulation. Not exempted by s.4, so covered by social security.',
        'Temporary staff: covered by social security, because s.4(1) as amended in 2015 exempts only civil servants and permanent employees.',
        'State enterprises and university staff: each has its own benefit rules. Ask HR before signing.',
      ],
    ),
    GuideSection(
      title: 'สวัสดิการรักษาพยาบาลข้าราชการ',
      titleEn: 'Civil-servant medical benefits',
      points: [
        'ข้าราชการเบิกค่ารักษาพยาบาลได้ตาม พ.ร.ฎ.เงินสวัสดิการเกี่ยวกับการรักษาพยาบาล ดูแลโดยกรมบัญชีกลาง',
        'ใช้สิทธิได้ทั้งตัวเองและครอบครัว: บิดามารดา คู่สมรสที่จดทะเบียนสมรส และบุตรชอบด้วยกฎหมายไม่เกิน 3 คนที่ยังไม่บรรลุนิติภาวะ (ไม่รวมบุตรบุญธรรม)',
        'ต่างจากประกันสังคมที่คุ้มครองเฉพาะตัวผู้ประกันตน นี่คือเหตุผลที่หลายคนอยากรับราชการเพื่อดูแลพ่อแม่',
        'พนักงานราชการและลูกจ้างที่อยู่ในประกันสังคม ใช้สิทธิประกันสังคมแทน ไม่ได้สิทธิเบิกแบบข้าราชการ',
      ],
      pointsEn: [
        "Civil servants claim medical costs under the Royal Decree on Medical Benefits, administered by the Comptroller General's Department.",
        'It covers you and your family: parents, your legally married spouse, and up to 3 legitimate children who are still minors (adopted children excluded).',
        'Social security only covers the insured person, which is a big reason many people want a civil-service post to look after their parents.',
        'Government employees and staff in social security use social security instead, not civil-servant medical claims.',
      ],
    ),
    GuideSection(
      title: 'เงินหลังเกษียณ: บำนาญและ กบข.',
      titleEn: 'Retirement: pension and GPF',
      points: [
        'ข้าราชการที่บรรจุใหม่เป็นสมาชิก กบข. (กองทุนบำเหน็จบำนาญข้าราชการ) ถูกหักเงินสะสม 3% ของเงินเดือนทุกเดือน',
        'รัฐส่งเงินสมทบและเงินชดเชยเข้าบัญชี กบข. ให้ด้วย และออมเพิ่มเองได้ รวมแล้วไม่เกิน 30% ของเงินเดือน',
        'เกษียณแล้วเลือกรับบำนาญรายเดือนได้ บำนาญต้องไม่เกิน 70% ของเงินเดือนเฉลี่ย 60 เดือนสุดท้าย',
        'เช็กยอดเงินและเลือกแผนลงทุนได้ในแอป My GPF หรือเว็บ gpf.or.th',
      ],
      pointsEn: [
        'Newly appointed civil servants join the GPF and contribute 3% of salary every month.',
        'The government also pays contributions and compensation into your GPF account, and you can save extra, up to 30% of salary in total.',
        'At retirement you can take a monthly pension, capped at 70% of your average salary over the last 60 months.',
        'Check your balance and pick an investment plan in the My GPF app or at gpf.or.th.',
      ],
    ),
    GuideSection(
      title: 'อยากรับราชการ เริ่มยังไง',
      titleEn: 'How to get in',
      points: [
        'สอบภาค ก. (ความรู้ความสามารถทั่วไป) ของสำนักงาน ก.พ. ก่อน สมัครที่ job3.ocsc.go.th มีทั้งแบบกระดาษและแบบ e-Exam',
        'คนที่จะเรียนจบในปีการศึกษานั้นสมัครได้ เปิดรับสมัครปีละรอบ มักช่วงต้นปี เช็กวันจริงในประกาศสำนักงาน ก.พ. ทุกปี',
        'ผ่านภาค ก. แล้ว ไปสมัครสอบภาค ข. (ความรู้เฉพาะตำแหน่ง) และภาค ค. (สัมภาษณ์) ตามประกาศของหน่วยงานที่อยากเข้า',
        'พนักงานราชการสมัครตามประกาศของแต่ละหน่วยงาน ส่วนใหญ่ไม่ต้องใช้ผลภาค ก. ดูคุณสมบัติในประกาศให้ละเอียด',
        'ประกาศรับสมัครจริงอยู่บนเว็บ .go.th ของหน่วยงาน ระวังเพจที่เรียกเก็บเงิน "ฝากเข้าทำงาน"',
      ],
      pointsEn: [
        'First pass the OCSC general exam (Part A). Apply at job3.ocsc.go.th, either on paper or as an e-Exam.',
        'Final-year students can apply. Registration opens once a year, usually early in the year; check the OCSC announcement each year for exact dates.',
        'With Part A passed, apply for Part B (job knowledge) and Part C (interview) in each agency\'s own announcement.',
        'Government employee posts are advertised by each agency and usually do not require Part A. Read the requirements carefully.',
        'Real job notices are on the agency\'s .go.th website. Beware of pages charging money to "get you in".',
      ],
    ),
  ],
  tip: 'ไม่แน่ใจว่าตำแหน่งที่ได้เป็นแบบไหน ดูในประกาศรับสมัครหรือสัญญาจ้าง จะเขียนว่า "ข้าราชการ" "พนักงานราชการ" หรือ "ลูกจ้างชั่วคราว" ชัดเจน',
  tipEn: 'Not sure which type a post is? The job notice or contract will say "civil servant", "government employee" or "temporary employee".',
  actions: [
    GuideAction('/labor', 'ดูเรื่องไม่มีประกันสังคมในหน้ากฎหมายแรงงาน', 'No social security? See Labor law'),
    GuideAction('/interview', 'ซ้อมคำถามสัมภาษณ์', 'Practice interview questions'),
  ],
);

/// มารยาทอีเมลในที่ทำงาน (ความรู้ทั่วไป ไม่มีแหล่งข้อมูลทางการ จึงไม่อยู่ใน guideArticles)
const emailEtiquetteGuide = GuideArticle(
  id: 'email_etiquette',
  title: 'มารยาทอีเมล',
  titleEn: 'Email etiquette',
  heading: 'เขียนอีเมลงานให้ดูเป็นมืออาชีพ',
  headingEn: 'Writing work emails that look professional',
  sourceLabel: 'แนวทางทั่วไปที่ใช้กันในที่ทำงาน แต่ละบริษัทอาจมีธรรมเนียมต่างกัน',
  sourceLabelEn: 'Common workplace practice. Each company may have its own habits.',
  sources: [],
  sections: [
    GuideSection(
      title: 'To, CC, BCC ต่างกันยังไง',
      titleEn: 'To, CC and BCC',
      points: [
        'To: คนที่ต้องอ่านและต้องทำอะไรต่อ เช่น หัวหน้าที่ต้องอนุมัติ',
        'CC: คนที่ควรรู้ แต่ไม่ต้องตอบ เช่น ใส่ HR ไว้ตอนลา หรือใส่หัวหน้าไว้ตอนคุยกับลูกค้า',
        'BCC: ส่งให้หลายคนโดยไม่ให้เห็นอีเมลกัน เช่น ส่งข่าวให้ลูกค้าหลายราย ไม่ควรใช้แอบให้คนอื่นอ่านโดยที่ผู้รับไม่รู้',
        'ถ้าไม่แน่ใจว่าควรใส่ใคร ถามหัวหน้าหรือดูอีเมลเก่าของทีมว่าเขาใส่ใครกัน',
      ],
      pointsEn: [
        'To: people who need to read it and act, such as a manager who must approve.',
        'CC: people who should know but need not reply, such as HR on a leave request or your manager on a client email.',
        'BCC: sending to many people without showing everyone’s address, such as an update to several clients. Do not use it to secretly copy someone in.',
        'If unsure who to include, ask your manager or look at how past team emails were sent.',
      ],
    ),
    GuideSection(
      title: 'Reply กับ Reply all',
      titleEn: 'Reply or Reply all',
      points: [
        'Reply: ตอบเฉพาะคนส่ง ใช้เป็นค่าเริ่มต้น',
        'Reply all: ใช้เมื่อทุกคนในเมลต้องรู้คำตอบนี้จริงๆ เช่น ยืนยันวันประชุมกับทั้งทีม',
        'อย่ากด Reply all เพื่อตอบแค่ "ขอบคุณครับ" หรือ "รับทราบค่ะ" ในเมลที่มีคนเยอะ',
        'Forward: ส่งต่อเมลให้คนที่ไม่ได้อยู่ในเมลเดิม เขียนบอกสั้นๆ ด้านบนว่าส่งต่อเพราะอะไร',
      ],
      pointsEn: [
        'Reply: answers only the sender. Make it your default.',
        'Reply all: only when everyone on the thread needs your answer, such as confirming a meeting date for the team.',
        'Do not Reply all just to say "Thanks" or "Noted" on a large thread.',
        'Forward: sends the email to someone who was not on it. Add a short note at the top saying why.',
      ],
    ),
    GuideSection(
      title: 'หัวเรื่อง (Subject)',
      titleEn: 'Subject lines',
      points: [
        'บอกเรื่องและสิ่งที่ต้องการในหัวเรื่อง อ่านแล้วรู้เลยว่าเกี่ยวกับอะไร เช่น "ขอลาป่วย วันที่ 12 ธ.ค." แทน "เรื่องลา"',
        'ใส่ชื่อตัวเองต่อท้ายเมื่อส่งหาคนนอก เช่น อีเมลสมัครงาน',
        'เรื่องใหม่ส่งเมลใหม่ ไม่ตอบต่อในเมลเรื่องเก่า จะได้ค้นเจอง่าย',
      ],
      pointsEn: [
        'Say the topic and what you need, e.g. "Sick leave request – 12 Dec" rather than "Leave".',
        'Add your name at the end when writing to people outside the company, such as job applications.',
        'New topic, new email. Do not reply on an old thread about something else.',
      ],
    ),
    GuideSection(
      title: 'เนื้อหาและไฟล์แนบ',
      titleEn: 'Body and attachments',
      points: [
        'บอกสิ่งที่ต้องการตั้งแต่ย่อหน้าแรก แล้วค่อยให้รายละเอียด',
        'ย่อหน้าละ 2–3 บรรทัด ถ้ามีหลายเรื่องใช้ข้อ 1, 2, 3',
        'แนบไฟล์แล้วบอกในเนื้อหาว่าแนบอะไรไว้ ตั้งชื่อไฟล์ให้รู้เรื่อง เช่น Report_Nov2026_ชื่อ.pdf',
        'อ่านทวนก่อนส่งทุกครั้ง เช็กชื่อผู้รับ การสะกดชื่อคน และไฟล์แนบ',
      ],
      pointsEn: [
        'Say what you need in the first paragraph, then give details.',
        'Keep paragraphs to 2–3 lines. Use 1, 2, 3 for several points.',
        'Mention attachments in the body and name files clearly, e.g. Report_Nov2026_Name.pdf.',
        'Reread before sending: check recipients, how you spelled names, and attachments.',
      ],
    ),
    GuideSection(
      title: 'ลายเซ็นท้ายอีเมล',
      titleEn: 'Your email signature',
      points: [
        'ควรมี: ชื่อ-นามสกุล ตำแหน่ง แผนก ชื่อบริษัท และเบอร์โทร',
        'ตั้งไว้ในแอปอีเมลครั้งเดียว ทุกเมลจะมีให้เอง (Gmail: การตั้งค่า > ทั่วไป > ลายเซ็น)',
        'ไม่ต้องใส่คำคม รูปใหญ่ หรือสีเยอะ ใช้โลโก้บริษัทตามที่บริษัทกำหนด',
      ],
      pointsEn: [
        'Include: full name, job title, team, company and phone number.',
        'Set it once in your mail app and it is added automatically (Gmail: Settings > General > Signature).',
        'Skip quotes, big images and lots of color. Use the company logo only if the company asks.',
      ],
    ),
    GuideSection(
      title: 'เวลาส่งและการตอบกลับ',
      titleEn: 'Timing and replies',
      points: [
        'ตอบเมลงานภายใน 1 วันทำการ ถ้ายังตอบไม่ได้ บอกก่อนว่าได้รับแล้วและจะตอบเมื่อไร',
        'เรื่องด่วนจริงให้โทรหรือแชตด้วย อย่ารออีเมลอย่างเดียว',
        'อีเมลที่เขียนตอนอารมณ์ไม่ดี เก็บไว้ในร่างก่อน อ่านใหม่อีกครั้งค่อยส่ง',
      ],
      pointsEn: [
        'Reply to work email within one working day. If you cannot answer yet, say you got it and when you will reply.',
        'For something truly urgent, call or chat as well. Do not rely on email alone.',
        'If you wrote it while upset, keep it as a draft and reread it later before sending.',
      ],
    ),
  ],
  tip: 'ไม่แน่ใจว่าควรเขียนแบบไหน ลองเปิดแบบอีเมลในแอป แล้วแก้ให้ตรงกับเรื่องของคุณ',
  tipEn: 'Not sure how to write it? Start from one of the email templates in the app and adapt it.',
  actions: [GuideAction('/email-templates', 'ไปที่อีเมลงาน', 'Go to Work emails')],
);

const guideArticles = [
  rentingGuide,
  taxFilingGuide,
  socialSecurityBenefitsGuide,
  probationGuide,
  resigningGuide,
  scamGuide,
  governmentJobsGuide,
];
