import '../../profile/domain/user_profile.dart';
import 'checklist_item.dart';

const _hasIncome = [CareerStatus.working, CareerStatus.freelance];

const List<ChecklistItem> checklistItems = [
  // ───────────── หลังเรียนจบ ─────────────
  ChecklistItem(
    id: 'grad_documents',
    phase: ChecklistPhase.graduation,
    title: 'ขอใบรับรองการศึกษาและทรานสคริปต์',
    detail:
        'บริษัทส่วนใหญ่ขอตอนสมัครหรือวันเริ่มงาน ขอทั้งภาษาไทยและอังกฤษ '
        'และขอไว้หลายชุด เก็บไฟล์สแกนไว้ในเครื่องด้วย',
  ),
  ChecklistItem(
    id: 'grad_ceremony',
    phase: ChecklistPhase.graduation,
    title: 'เช็กกำหนดการรับปริญญา',
    detail:
        'ดูวันลงทะเบียน ซ้อมย่อย ซ้อมใหญ่ ถ้าเริ่มงานแล้วจะได้ลางานล่วงหน้า',
  ),
  ChecklistItem(
    id: 'grad_military',
    phase: ChecklistPhase.graduation,
    title: 'เช็กเรื่องการเกณฑ์ทหาร',
    detail:
        'ถ้าเคยผ่อนผันเพราะเรียนอยู่ การผ่อนผันจะสิ้นสุดเมื่อเรียนจบ '
        'ต้องเข้ารับการตรวจเลือกตามกำหนด (ช่วง 1–12 เม.ย. ของทุกปี) '
        'ติดต่อสัสดีอำเภอตามภูมิลำเนาเพื่อเช็กวันและสถานที่ '
        'ถ้าได้งานแล้ว แจ้งบริษัทล่วงหน้าเพื่อลาไปตรวจเลือก',
    onlyIfMilitaryService: true,
  ),
  ChecklistItem(
    id: 'grad_student_loan',
    phase: ChecklistPhase.graduation,
    title: 'เช็กยอดหนี้และวันเริ่มชำระ กยศ.',
    detail:
        'หลังจบมีระยะปลอดหนี้ 2 ปี งวดแรกครบกำหนด 5 ก.ค. เช็กยอดหนี้และตารางผ่อน '
        'ในแอป กยศ. Connect อย่าปล่อยให้ค้างชำระ เพราะจะมีเงินเพิ่ม',
    route: '/student-loan',
    routeLabel: 'เปิดหน้า กยศ.',
    onlyIfStudentLoan: true,
  ),
  ChecklistItem(
    id: 'grad_profile',
    phase: ChecklistPhase.graduation,
    title: 'ตั้งอีเมลและโปรไฟล์ให้ดูเป็นมืออาชีพ',
    detail:
        'ใช้อีเมลชื่อ-นามสกุล เลิกใช้อีเมลมหาลัยที่จะถูกปิด '
        'อัปเดต LinkedIn และรวมผลงานไว้ใน GitHub หรือพอร์ตโฟลิโอ',
  ),

  // ───────────── หางาน ─────────────
  ChecklistItem(
    id: 'job_resume',
    phase: ChecklistPhase.jobSearch,
    title: 'ทำเรซูเม่และพอร์ตโฟลิโอ',
    detail:
        'ยาว 1 หน้า เน้นโปรเจกต์ สหกิจ และกิจกรรมที่เกี่ยวกับงาน '
        'ปรับให้ตรงกับตำแหน่งที่สมัครทุกครั้ง',
    forStatuses: [CareerStatus.seeking],
  ),
  ChecklistItem(
    id: 'job_apply_email',
    phase: ChecklistPhase.jobSearch,
    title: 'เขียนอีเมลสมัครงาน',
    detail: 'มี template ภาษาไทยและอังกฤษให้กรอกแล้วคัดลอกไปใช้ได้เลย',
    route: '/email-templates',
    routeLabel: 'เปิดอีเมลงาน',
    forStatuses: [CareerStatus.seeking],
  ),
  ChecklistItem(
    id: 'job_interview',
    phase: ChecklistPhase.jobSearch,
    title: 'ฝึกตอบคำถามสัมภาษณ์',
    detail:
        'เตรียมเล่าเรื่องตัวเอง จุดแข็ง และโปรเจกต์ที่ภูมิใจ '
        'ฝึกตอบเป็นภาษาอังกฤษด้วย',
    route: '/english',
    routeLabel: 'เปิด English',
    forStatuses: [CareerStatus.seeking],
  ),
  ChecklistItem(
    id: 'job_salary_research',
    phase: ChecklistPhase.jobSearch,
    title: 'เตรียมตัวเลขเงินเดือนที่จะขอ',
    detail:
        'ดูช่วงเงินเดือนของตำแหน่งนั้นในตลาด และคำนวณว่าเงินเดือนเท่านี้ได้รับจริงเท่าไร',
    route: '/salary-negotiation',
    routeLabel: 'เปิดต่อรองเงินเดือน',
    forStatuses: [CareerStatus.seeking],
  ),
  ChecklistItem(
    id: 'job_scam',
    phase: ChecklistPhase.jobSearch,
    title: 'รู้ทันประกาศงานหลอก',
    detail:
        'งานจริงไม่ให้โอนเงินก่อน ไม่ขอรหัส OTP หรือให้เปิดบัญชีให้ใคร '
        'ระวังงานที่เงินดีเกินจริงแต่ไม่บอกรายละเอียดบริษัท',
    forStatuses: [CareerStatus.seeking],
  ),

  // ───────────── ก่อนเริ่มงาน ─────────────
  ChecklistItem(
    id: 'start_contract',
    phase: ChecklistPhase.beforeStart,
    title: 'อ่านสัญญาจ้างให้ครบก่อนเซ็น',
    detail:
        'ดูระยะทดลองงาน เงินเดือน สวัสดิการ เวลาทำงาน '
        'การแจ้งลาออกล่วงหน้า และข้อห้ามทำงานกับคู่แข่ง',
    route: '/labor',
    routeLabel: 'เปิดกฎหมายแรงงาน',
    forStatuses: [CareerStatus.working],
  ),
  ChecklistItem(
    id: 'start_net_salary',
    phase: ChecklistPhase.beforeStart,
    title: 'คำนวณเงินเดือนที่จะได้รับจริง',
    detail: 'หักประกันสังคมและภาษีแล้วเหลือเท่าไร จะได้วางแผนค่าใช้จ่ายถูก',
    route: '/salary',
    routeLabel: 'เปิดเงินเดือน',
    forStatuses: [CareerStatus.working],
  ),
  ChecklistItem(
    id: 'start_housing',
    phase: ChecklistPhase.beforeStart,
    title: 'หาที่พักใกล้ที่ทำงาน (ถ้าต้องย้าย)',
    detail:
        'อ่านสัญญาเช่าให้ครบ ถ่ายรูปห้องวันย้ายเข้า และเตรียมเงินก้อนสำหรับเงินประกันกับค่าเช่าล่วงหน้า',
    route: '/renting',
    routeLabel: 'เปิดเช่าห้องครั้งแรก',
    forStatuses: [CareerStatus.working],
  ),
  ChecklistItem(
    id: 'start_documents',
    phase: ChecklistPhase.beforeStart,
    title: 'เตรียมเอกสารวันแรก',
    detail:
        'บัตรประชาชน สำเนาทะเบียนบ้าน วุฒิการศึกษา สมุดบัญชีธนาคาร '
        'และรูปถ่าย (ถาม HR ล่วงหน้าว่าต้องใช้อะไรบ้าง)',
    forStatuses: [CareerStatus.working],
  ),
  ChecklistItem(
    id: 'start_student_loan',
    phase: ChecklistPhase.beforeStart,
    title: 'แจ้งเรื่องหนี้ กยศ. กับฝ่ายบุคคล',
    detail:
        'ผู้กู้ กยศ. ที่ทำงานมีเงินเดือน จะถูกหักชำระหนี้ผ่านนายจ้างตั้งแต่งวดปีที่ 2 '
        '(งวดแรกจ่ายเอง) เช็กยอดหักในสลิปทุกเดือน',
    onlyIfStudentLoan: true,
    forStatuses: [CareerStatus.working],
  ),

  // ───────────── เดือนแรก ─────────────
  ChecklistItem(
    id: 'month_payslip',
    phase: ChecklistPhase.firstMonth,
    title: 'อ่านสลิปเงินเดือนแรก',
    detail: 'เช็กว่ารายการหักถูกต้อง และเงินเข้าตรงตามที่คำนวณไว้',
    route: '/payslip',
    routeLabel: 'เปิดสลิปเงินเดือน',
    forStatuses: [CareerStatus.working],
  ),
  ChecklistItem(
    id: 'month_social_security',
    phase: ChecklistPhase.firstMonth,
    title: 'เช็กสิทธิประกันสังคมและเลือกโรงพยาบาล',
    detail:
        'ดูสิทธิและโรงพยาบาลของตัวเองในแอป SSO Connect '
        'เปลี่ยนโรงพยาบาลให้ใกล้บ้านหรือที่ทำงานได้',
    route: '/social-security',
    routeLabel: 'เปิดประกันสังคม',
    forStatuses: [CareerStatus.working],
  ),
  ChecklistItem(
    id: 'month_freelance_ss',
    phase: ChecklistPhase.firstMonth,
    title: 'สมัครประกันสังคมมาตรา 40',
    detail:
        'ฟรีแลนซ์ไม่มีนายจ้างหักประกันสังคมให้ สมัครมาตรา 40 เองได้ '
        'เพื่อรับสิทธิเงินทดแทนเจ็บป่วยและชราภาพ',
    forStatuses: [CareerStatus.freelance],
  ),
  ChecklistItem(
    id: 'month_pvd',
    phase: ChecklistPhase.firstMonth,
    title: 'ตัดสินใจเรื่องกองทุนสำรองเลี้ยงชีพ (PVD)',
    detail:
        'ถ้าบริษัทมี PVD นายจ้างจะสมทบเพิ่มให้ เท่ากับได้เงินเพิ่ม '
        'และนำส่วนที่เราสะสมไปลดหย่อนภาษีได้ เลือกแผนลงทุนตามความเสี่ยงที่รับได้',
    forStatuses: [CareerStatus.working],
  ),
  ChecklistItem(
    id: 'month_budget',
    phase: ChecklistPhase.firstMonth,
    title: 'วางแผนแบ่งเงินเดือน',
    detail: 'แบ่งค่าใช้จ่ายจำเป็น เงินออม และเงินใช้เล่น ตั้งแต่เดือนแรก',
    route: '/financial-planning',
    routeLabel: 'เปิดวางแผนการเงิน',
    forStatuses: _hasIncome,
  ),
  ChecklistItem(
    id: 'month_emergency',
    phase: ChecklistPhase.firstMonth,
    title: 'เริ่มเก็บเงินสำรองฉุกเฉิน',
    detail:
        'เป้าหมาย 3–6 เท่าของค่าใช้จ่ายต่อเดือน เก็บในบัญชีที่ถอนได้ทันที '
        'ทำข้อนี้ก่อนเริ่มลงทุน',
    forStatuses: _hasIncome,
  ),

  // ───────────── ทุกปี ─────────────
  ChecklistItem(
    id: 'year_deduction',
    phase: ChecklistPhase.yearly,
    title: 'วางแผนลดหย่อนภาษีก่อนสิ้นปี',
    detail:
        'ประกันและกองทุนลดหย่อนต้องซื้อภายใน 31 ธ.ค. ของปีนั้น '
        'เช็กก่อนว่าคุ้มไหม',
    route: '/tax-deduction',
    routeLabel: 'เปิดวางแผนลดหย่อน',
    forStatuses: _hasIncome,
  ),
  ChecklistItem(
    id: 'year_50tawi',
    phase: ChecklistPhase.yearly,
    title: 'ขอหนังสือรับรองการหักภาษี ณ ที่จ่าย (50 ทวิ)',
    detail:
        'ใช้ประกอบการยื่นภาษี พนักงานได้จากบริษัทช่วงต้นปี '
        'ฟรีแลนซ์ต้องขอจากผู้ว่าจ้างทุกงาน',
    forStatuses: _hasIncome,
  ),
  ChecklistItem(
    id: 'year_file_tax',
    phase: ChecklistPhase.yearly,
    title: 'ยื่นภาษีเงินได้ประจำปี',
    detail:
        'ยื่นช่วง 1 ม.ค. – 31 มี.ค. ของปีถัดไป (ยื่นออนไลน์มักได้ขยายเวลา) '
        'พนักงานยื่น ภ.ง.ด.91 ฟรีแลนซ์ยื่น ภ.ง.ด.90 '
        'แม้ไม่ต้องเสียภาษีก็ควรยื่น เพื่อขอคืนภาษีที่ถูกหักไว้',
    route: '/tax',
    routeLabel: 'เปิดภาษี',
    forStatuses: _hasIncome,
  ),
];
