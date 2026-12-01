import '../../../core/config/data_sources.dart';
import 'guide_article.dart';

// เนื้อหาคู่มือ ตรวจล่าสุด ธ.ค. 2569
// ตัวเลขที่เปลี่ยนทุกปี (วันหมดเขต วงเงิน) ให้เช็กกับหน่วยงานอีกครั้งก่อนใช้

/// คู่มือยื่นภาษีออนไลน์ทีละขั้น
const taxFilingGuide = GuideArticle(
  id: 'tax_filing',
  title: 'ยื่นภาษีออนไลน์',
  titleEn: 'Filing your tax online',
  heading: 'ยื่นภาษีครั้งแรก ทีละขั้น 🧾',
  headingEn: 'Your first tax return, step by step 🧾',
  sourceLabel: 'ขั้นตอนตามระบบ e-Filing ของกรมสรรพากร',
  sourceLabelEn: 'Based on the Revenue Department e-Filing system',
  sources: [DataSources.revenueDepartment],
  sections: [
    GuideSection(
      title: '📅 ยื่นเมื่อไร ใครต้องยื่น',
      titleEn: '📅 When and who',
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
      title: '📝 ภ.ง.ด.91 กับ ภ.ง.ด.90 ต่างกันยังไง',
      titleEn: '📝 PND 91 vs PND 90',
      points: [
        'ภ.ง.ด.91: มีรายได้จากเงินเดือนอย่างเดียว (เงินได้ประเภท 40(1)) พนักงานประจำส่วนใหญ่ใช้แบบนี้',
        'ภ.ง.ด.90: มีรายได้อื่นด้วย เช่น งานฟรีแลนซ์ 40(2) ค่าเช่า ขายของ หรือทำงานประจำแล้วรับฟรีแลนซ์เสริม',
        'ไม่ต้องจำ ในระบบ e-Filing ให้ติ๊กประเภทรายได้ที่มี ระบบจะเลือกแบบให้เอง',
      ],
      pointsEn: [
        'PND 91: salary income only (type 40(1)). Most full-time employees use this form.',
        'PND 90: you also have other income, such as freelance work (40(2)), rent, selling things, or a side gig on top of your job.',
        'No need to memorise: tick the income types you have in e-Filing and the system picks the form for you.',
      ],
    ),
    GuideSection(
      title: '🗂️ เตรียมก่อนยื่น',
      titleEn: '🗂️ What to prepare',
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
      title: '🔐 ขั้นที่ 1: เข้าสู่ระบบ',
      titleEn: '🔐 Step 1: Log in',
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
      title: '✍️ ขั้นที่ 2: กรอกรายได้จาก 50 ทวิ',
      titleEn: '✍️ Step 2: Enter income from your 50 Tawi',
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
      title: '🧮 ขั้นที่ 3: ใส่ลดหย่อนแล้วตรวจยอด',
      titleEn: '🧮 Step 3: Add deductions and check',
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
      title: '💸 ขั้นที่ 4: ยื่น แล้วรอเงินคืนหรือจ่ายเพิ่ม',
      titleEn: '💸 Step 4: Submit, then get a refund or pay',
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
      title: '⚠️ พลาดบ่อย',
      titleEn: '⚠️ Common mistakes',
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
  tip: '📞 สงสัยเรื่องภาษี โทรศูนย์สารนิเทศสรรพากร 1161',
  tipEn: '📞 Questions about tax? Call the Revenue Department hotline 1161.',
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
  heading: 'จ่ายประกันสังคมทุกเดือน ใช้สิทธิอะไรได้บ้าง 🏥',
  headingEn: 'You pay every month. Here is what you get 🏥',
  sourceLabel: 'สิทธิผู้ประกันตนมาตรา 33 ตรวจล่าสุด ธ.ค. 2569',
  sourceLabelEn: 'Section 33 benefits, last checked Dec 2026',
  sources: [DataSources.socialSecurityOffice],
  sections: [
    GuideSection(
      title: '📱 เริ่มจากโหลดแอป',
      titleEn: '📱 Start with the app',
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
      title: '🏥 รักษาพยาบาล',
      titleEn: '🏥 Medical care',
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
      title: '🦷 ทำฟัน',
      titleEn: '🦷 Dental care',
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
      title: '🔄 เปลี่ยนโรงพยาบาล',
      titleEn: '🔄 Changing hospital',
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
      title: '💰 เงินที่ได้ในกรณีอื่น',
      titleEn: '💰 Other cash benefits',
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
      title: '🚪 ถ้าออกจากงาน',
      titleEn: '🚪 If you leave your job',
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
  tip: '📞 สายด่วนประกันสังคม 1506',
  tipEn: '📞 Social Security Office hotline: 1506',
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
  heading: 'ทดลองงานยังไงให้ผ่าน และรู้สิทธิตัวเอง 💼',
  headingEn: 'Passing probation and knowing your rights 💼',
  sourceLabel: 'พ.ร.บ.คุ้มครองแรงงาน พ.ศ. 2541 มาตรา 17, 17/1, 118',
  sourceLabelEn: 'Labor Protection Act B.E. 2541, sections 17, 17/1, 118',
  sources: [DataSources.laborProtection],
  sections: [
    GuideSection(
      title: '⚖️ ทดลองงาน = ลูกจ้างเต็มตัว',
      titleEn: '⚖️ On probation, you are still an employee',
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
      title: '🔢 ทำไมหลายที่ทดลองงาน 119 วัน',
      titleEn: '🔢 Why so many companies use 119 days',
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
      title: '🚪 ถ้าไม่ผ่านโปร',
      titleEn: '🚪 If you do not pass',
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
      title: '✅ ทำยังไงให้ผ่านโปร',
      titleEn: '✅ How to pass',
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
      title: '📁 เก็บหลักฐานไว้',
      titleEn: '📁 Keep records',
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
  tip: '⚠️ ข้อมูลนี้เป็นภาพรวมของกฎหมาย ไม่ใช่คำปรึกษาทางกฎหมาย ถ้ามีข้อพิพาทจริงให้ปรึกษาสายด่วน 1546 หรือทนายความ',
  tipEn: '⚠️ This is a general overview of the law, not legal advice. For a real dispute, call 1546 or consult a lawyer.',
  actions: [
    GuideAction('/labor', 'เปิดกฎหมายแรงงาน', 'Open labor law'),
    GuideAction('/email-templates', 'อีเมลขอฟีดแบ็ก/คุยกับหัวหน้า', 'Emails to your manager'),
  ],
);

const guideArticles = [taxFilingGuide, socialSecurityBenefitsGuide, probationGuide];
