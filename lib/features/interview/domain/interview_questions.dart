class InterviewQuestion {
  final String thai;
  final String english;
  final String tip;

  const InterviewQuestion({
    required this.thai,
    required this.english,
    required this.tip,
  });
}

class CareerField {
  final String emoji;
  final String name;
  final List<InterviewQuestion> questions;

  const CareerField({
    required this.emoji,
    required this.name,
    required this.questions,
  });
}

const List<CareerField> careerFields = [
  CareerField(
    emoji: '⭐',
    name: 'คำถามทั่วไป (ทุกสาย)',
    questions: [
      InterviewQuestion(
        thai: 'แนะนำตัวเองหน่อย',
        english: 'Tell me about yourself.',
        tip: 'ตอบ 1–2 นาที: ตอนนี้เป็นใคร → ประสบการณ์หรือโปรเจกต์เด่น → ทำไมสนใจตำแหน่งนี้ ไม่ต้องเล่าประวัติตั้งแต่เด็ก',
      ),
      InterviewQuestion(
        thai: 'ทำไมถึงสนใจบริษัทเรา',
        english: 'Why do you want to work here?',
        tip: 'หาข้อมูลบริษัทก่อนไป พูดถึงสินค้า ค่านิยม หรือโปรเจกต์ของบริษัทที่ตรงกับสิ่งที่เราสนใจจริง ๆ',
      ),
      InterviewQuestion(
        thai: 'จุดแข็งและจุดอ่อนของคุณคืออะไร',
        english: 'What are your strengths and weaknesses?',
        tip: 'จุดแข็งให้มีตัวอย่างประกอบ จุดอ่อนให้เลือกเรื่องจริงที่ไม่ใช่หัวใจของงาน และบอกว่ากำลังพัฒนาอยู่ยังไง',
      ),
      InterviewQuestion(
        thai: 'เล่าถึงครั้งที่เจอปัญหาในการทำงานกลุ่ม แล้วแก้ยังไง',
        english: 'Tell me about a time you faced a challenge in a team.',
        tip: 'ใช้โครงสร้าง STAR: Situation (สถานการณ์) → Task (หน้าที่เรา) → Action (เราทำอะไร) → Result (ผลลัพธ์ เป็นตัวเลขยิ่งดี)',
      ),
      InterviewQuestion(
        thai: 'อีก 3–5 ปี เห็นตัวเองเป็นยังไง',
        english: 'Where do you see yourself in five years?',
        tip: 'ตอบให้เชื่อมกับการเติบโตในสายงานนี้ เช่น อยากเชี่ยวชาญด้านไหน ไม่จำเป็นต้องบอกตำแหน่งเป๊ะ',
      ),
      InterviewQuestion(
        thai: 'คาดหวังเงินเดือนเท่าไร',
        english: 'What are your salary expectations?',
        tip: 'หาข้อมูลช่วงเงินเดือนในตลาดก่อน ตอบเป็นช่วง เช่น 25,000–28,000 และบอกว่ายืดหยุ่นตามสวัสดิการได้',
      ),
      InterviewQuestion(
        thai: 'มีคำถามอะไรอยากถามเราไหม',
        english: 'Do you have any questions for us?',
        tip: 'เตรียมไป 2–3 ข้อเสมอ เช่น หน้าตาของงานใน 3 เดือนแรก ทีมทำงานกันยังไง วัดผลงานจากอะไร',
      ),
    ],
  ),
  CareerField(
    emoji: '💻',
    name: 'IT / Software Developer',
    questions: [
      InterviewQuestion(
        thai: 'เล่าโปรเจกต์ที่ภูมิใจที่สุด คุณรับผิดชอบส่วนไหน',
        english: 'Walk me through a project you are proud of.',
        tip: 'บอกปัญหาที่แก้ tech stack ที่ใช้ ส่วนที่เราทำเอง และสิ่งที่จะทำต่างออกไปถ้าได้ทำใหม่ เปิด GitHub ให้ดูได้ยิ่งดี',
      ),
      InterviewQuestion(
        thai: 'ถ้าเจอบั๊กที่หาสาเหตุไม่เจอ คุณทำยังไง',
        english: 'How do you approach debugging a difficult issue?',
        tip: 'อธิบายเป็นขั้น: ทำให้เกิดซ้ำได้ → อ่าน log/error → ตัดส่วนที่ไม่เกี่ยวออก → ทดสอบสมมติฐานทีละข้อ → ถามทีมเมื่อติดนาน',
      ),
      InterviewQuestion(
        thai: 'ความต่างระหว่าง SQL กับ NoSQL / REST API ทำงานยังไง',
        english: 'Explain the difference between SQL and NoSQL databases.',
        tip: 'คำถามพื้นฐานแบบนี้มักตามด้วย "แล้วเลือกใช้อันไหนเมื่อไร" ตอบพร้อมตัวอย่างการใช้งานจริง',
      ),
      InterviewQuestion(
        thai: 'ใช้ Git ทำงานร่วมกับทีมยังไง',
        english: 'How do you use Git when working in a team?',
        tip: 'พูดถึง branch, pull request, code review และการแก้ merge conflict',
      ),
      InterviewQuestion(
        thai: 'ตามเทคโนโลยีใหม่ ๆ ยังไง',
        english: 'How do you keep your technical skills up to date?',
        tip: 'ยกตัวอย่างจริง เช่น คอร์สที่เรียน บทความที่อ่าน หรือโปรเจกต์ส่วนตัวที่ลองของใหม่',
      ),
    ],
  ),
  CareerField(
    emoji: '📊',
    name: 'Data / Business Analyst',
    questions: [
      InterviewQuestion(
        thai: 'เล่าครั้งที่ใช้ข้อมูลช่วยตัดสินใจ',
        english: 'Tell me about a time you used data to make a decision.',
        tip: 'เน้นคำถามทางธุรกิจที่ตั้งไว้ วิธีวิเคราะห์ และผลที่เกิดขึ้น ไม่ใช่แค่เครื่องมือที่ใช้',
      ),
      InterviewQuestion(
        thai: 'ถ้าข้อมูลมีค่าหายหรือผิดปกติ จัดการยังไง',
        english: 'How do you handle missing or messy data?',
        tip: 'บอกว่าตรวจหาสาเหตุก่อน แล้วเลือกลบ เติมค่า หรือแยกกลุ่ม ตามผลกระทบต่อการวิเคราะห์',
      ),
      InterviewQuestion(
        thai: 'อธิบายผลวิเคราะห์ให้คนที่ไม่ใช่สายเทคนิคฟังยังไง',
        english: 'How would you explain your findings to a non-technical audience?',
        tip: 'เริ่มจากข้อสรุปและสิ่งที่ควรทำ ใช้กราฟที่อ่านง่าย ตัดศัพท์เทคนิคออก',
      ),
      InterviewQuestion(
        thai: 'ใช้ SQL / Excel / Python ระดับไหน',
        english: 'What tools do you use for analysis, and how comfortable are you with SQL?',
        tip: 'ตอบตามจริง และยกตัวอย่างงานที่ทำ เช่น JOIN หลายตาราง ทำ pivot หรือสร้าง dashboard',
      ),
    ],
  ),
  CareerField(
    emoji: '🎨',
    name: 'Design / UX / UI',
    questions: [
      InterviewQuestion(
        thai: 'เล่ากระบวนการออกแบบงานในพอร์ตชิ้นหนึ่ง',
        english: 'Walk me through your design process for one portfolio project.',
        tip: 'เล่าตั้งแต่ปัญหาของผู้ใช้ รีเสิร์ช ไอเดีย ทดสอบ จนถึงผลลัพธ์ อย่าโชว์แค่ภาพสวย',
      ),
      InterviewQuestion(
        thai: 'ถ้าลูกค้าหรือหัวหน้าไม่ชอบงานออกแบบ ทำยังไง',
        english: 'How do you handle feedback you disagree with?',
        tip: 'แสดงว่ารับฟัง ถามเหตุผลเบื้องหลัง และใช้ข้อมูลผู้ใช้ช่วยตัดสินใจ ไม่ยึดความชอบส่วนตัว',
      ),
      InterviewQuestion(
        thai: 'ทำงานร่วมกับ developer ยังไง',
        english: 'How do you work with developers?',
        tip: 'พูดถึงการส่งไฟล์ให้ชัด (spec, design system) คุยเรื่องข้อจำกัดทางเทคนิคตั้งแต่ต้น',
      ),
      InterviewQuestion(
        thai: 'ออกแบบให้ทุกคนใช้งานได้ (accessibility) ยังไง',
        english: 'How do you consider accessibility in your designs?',
        tip: 'ยกตัวอย่าง เช่น contrast สี ขนาดตัวอักษร ปุ่มที่กดง่าย และ alt text',
      ),
    ],
  ),
  CareerField(
    emoji: '📣',
    name: 'Marketing / Content',
    questions: [
      InterviewQuestion(
        thai: 'เล่าแคมเปญหรือคอนเทนต์ที่เคยทำ แล้ววัดผลยังไง',
        english: 'Tell me about a campaign you worked on and how you measured success.',
        tip: 'บอกเป้าหมาย กลุ่มเป้าหมาย ช่องทาง และตัวเลข เช่น reach, engagement, conversion',
      ),
      InterviewQuestion(
        thai: 'ถ้าได้งบจำกัด จะโปรโมตสินค้าของเรายังไง',
        english: 'How would you promote our product with a limited budget?',
        tip: 'ศึกษาสินค้าของบริษัทก่อนไป เสนอไอเดียที่ทำได้จริงและวัดผลได้',
      ),
      InterviewQuestion(
        thai: 'ติดตามเทรนด์โซเชียลยังไง',
        english: 'How do you stay up to date with marketing trends?',
        tip: 'ยกตัวอย่างแบรนด์ที่ชอบ และอธิบายว่าทำไมแคมเปญนั้นถึงได้ผล',
      ),
      InterviewQuestion(
        thai: 'ถ้าคอนเทนต์โดนวิจารณ์เชิงลบในโซเชียล จะทำยังไง',
        english: 'How would you handle negative comments on social media?',
        tip: 'ตอบอย่างใจเย็น ตรวจสอบข้อเท็จจริง ตอบกลับอย่างสุภาพ และรู้ว่าเมื่อไรต้องส่งต่อหัวหน้า',
      ),
    ],
  ),
  CareerField(
    emoji: '🧾',
    name: 'บัญชี / การเงิน',
    questions: [
      InterviewQuestion(
        thai: 'ถ้าปิดบัญชีแล้วยอดไม่ตรง จะหาสาเหตุยังไง',
        english: 'What would you do if the accounts do not reconcile?',
        tip: 'อธิบายขั้นตอน: เช็กรายการปรับปรุง รายการซ้ำ วันที่ลงบัญชี และกระทบยอดกับเอกสาร',
      ),
      InterviewQuestion(
        thai: 'ใช้ Excel ระดับไหน ใช้ฟังก์ชันอะไรบ่อย',
        english: 'How would you rate your Excel skills?',
        tip: 'บอกฟังก์ชันที่ใช้จริง เช่น VLOOKUP/XLOOKUP, SUMIFS, Pivot Table พร้อมตัวอย่างงาน',
      ),
      InterviewQuestion(
        thai: 'รับมือกับงานช่วงปิดงบที่ต้องเร่งยังไง',
        english: 'How do you handle tight deadlines during month-end closing?',
        tip: 'พูดถึงการวางแผนล่วงหน้า จัดลำดับความสำคัญ และความละเอียดรอบคอบแม้งานจะเร่ง',
      ),
      InterviewQuestion(
        thai: 'รู้จักภาษีหัก ณ ที่จ่ายและภาษีมูลค่าเพิ่มแค่ไหน',
        english: 'What do you know about withholding tax and VAT?',
        tip: 'ทบทวนอัตราพื้นฐานและแบบฟอร์มที่ใช้ก่อนไปสัมภาษณ์',
      ),
    ],
  ),
  CareerField(
    emoji: '🤝',
    name: 'ขาย / บริการลูกค้า',
    questions: [
      InterviewQuestion(
        thai: 'ลองขายของชิ้นนี้ให้ฟังหน่อย',
        english: 'Sell me this pen.',
        tip: 'อย่าเริ่มที่สรรพคุณ ให้ถามความต้องการของผู้ซื้อก่อน แล้วค่อยเสนอว่าสินค้าตอบโจทย์ยังไง',
      ),
      InterviewQuestion(
        thai: 'ถ้าลูกค้าโมโหและต่อว่า จะทำยังไง',
        english: 'How would you deal with an angry customer?',
        tip: 'รับฟังจนจบ แสดงความเข้าใจ ไม่เถียง สรุปปัญหา เสนอทางแก้ และติดตามผล',
      ),
      InterviewQuestion(
        thai: 'ถ้าไม่ถึงเป้ายอดขาย จะทำยังไง',
        english: 'What would you do if you were behind on your sales target?',
        tip: 'แสดงว่าวิเคราะห์สาเหตุ ปรับแผน และขอคำแนะนำ ไม่โทษปัจจัยภายนอกอย่างเดียว',
      ),
      InterviewQuestion(
        thai: 'รับมือกับการถูกปฏิเสธบ่อย ๆ ยังไง',
        english: 'How do you handle rejection?',
        tip: 'บอกวิธีดูแลใจตัวเอง และการเรียนรู้จากแต่ละครั้งเพื่อปรับวิธีการ',
      ),
    ],
  ),
  CareerField(
    emoji: '👥',
    name: 'HR / บุคคล',
    questions: [
      InterviewQuestion(
        thai: 'ถ้าพนักงานสองคนขัดแย้งกัน จะจัดการยังไง',
        english: 'How would you handle a conflict between two employees?',
        tip: 'ฟังทั้งสองฝ่ายแยกกัน เป็นกลาง หาข้อเท็จจริง และเก็บเรื่องเป็นความลับ',
      ),
      InterviewQuestion(
        thai: 'รู้จักกฎหมายแรงงานเรื่องไหนบ้าง',
        english: 'What do you know about Thai labor law?',
        tip: 'ทบทวนเรื่องวันลา ค่าชดเชย การจ่าย OT และประกันสังคม (มีในหน้า "กฎหมายแรงงาน" ของแอป)',
      ),
      InterviewQuestion(
        thai: 'จะทำให้พนักงานใหม่ปรับตัวได้เร็วขึ้นยังไง',
        english: 'How would you improve onboarding for new employees?',
        tip: 'เสนอไอเดียที่จับต้องได้ เช่น บัดดี้ เช็กลิสต์สัปดาห์แรก และการติดตามผลหลัง 1 เดือน',
      ),
      InterviewQuestion(
        thai: 'จัดการข้อมูลส่วนบุคคลของพนักงานอย่างไรให้ปลอดภัย',
        english: 'How do you protect employee personal data?',
        tip: 'พูดถึงหลัก PDPA จำกัดคนเข้าถึง และใช้ข้อมูลตามวัตถุประสงค์เท่านั้น',
      ),
    ],
  ),
  CareerField(
    emoji: '⚙️',
    name: 'วิศวกรรม',
    questions: [
      InterviewQuestion(
        thai: 'เล่าโปรเจกต์จบหรือสหกิจที่ทำ คุณแก้ปัญหาอะไร',
        english: 'Tell me about your senior project or internship.',
        tip: 'อธิบายโจทย์ ข้อจำกัด วิธีคิด และผลลัพธ์ที่วัดได้ เตรียมภาพหรือแบบประกอบ',
      ),
      InterviewQuestion(
        thai: 'ถ้าต้องทำงานที่ไม่เคยทำมาก่อน จะเริ่มยังไง',
        english: 'How do you approach a task you have never done before?',
        tip: 'แสดงว่าค้นคว้าเอง ปรึกษาผู้รู้ และให้ความสำคัญกับความปลอดภัยและมาตรฐาน',
      ),
      InterviewQuestion(
        thai: 'ให้ความสำคัญกับความปลอดภัยในการทำงานยังไง',
        english: 'How do you ensure safety at work?',
        tip: 'ยกตัวอย่างการปฏิบัติจริง เช่น การตรวจเช็กอุปกรณ์ การทำตามขั้นตอน และการรายงานความเสี่ยง',
      ),
      InterviewQuestion(
        thai: 'ใช้โปรแกรมอะไรเป็นบ้าง',
        english: 'Which engineering software are you familiar with?',
        tip: 'บอกตามจริงพร้อมระดับความชำนาญ เช่น AutoCAD, SolidWorks, MATLAB และงานที่เคยใช้',
      ),
    ],
  ),
];
