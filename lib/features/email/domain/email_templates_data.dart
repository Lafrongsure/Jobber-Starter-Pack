import 'email_template.dart';

/// คลัง template อีเมลสำหรับคนเพิ่งเริ่มทำงาน
const List<EmailTemplate> emailTemplates = [
  // ───────────── การลา ─────────────
  EmailTemplate(
    title: 'ลาป่วย',
    description: 'แจ้งหัวหน้าว่าไม่สบาย ขอลาป่วย',
    category: EmailCategory.leave,
    thai: EmailContent(
      subject: 'ขอลาป่วย วันที่ [วันที่ลา]',
      body: '''เรียน คุณ[ชื่อหัวหน้า]

ดิฉัน/ผม [ชื่อของคุณ] ขออนุญาตลาป่วยในวันที่ [วันที่ลา] เนื่องจาก[อาการ] และต้องพักฟื้นตามคำแนะนำของแพทย์

สำหรับงานที่ค้างอยู่ ได้ฝากให้คุณ[ชื่อผู้ดูแลงานแทน]ช่วยดูแลแทนแล้ว หากมีเรื่องเร่งด่วน สามารถติดต่อได้ทางโทรศัพท์ [เบอร์โทร]

ขออภัยในความไม่สะดวก และขอบคุณครับ/ค่ะ

ขอแสดงความนับถือ
[ชื่อของคุณ]''',
    ),
    english: EmailContent(
      subject: 'Sick Leave Request – [Date]',
      body: '''Dear [Manager's name],

I'm not feeling well and would like to request sick leave on [Date].

I have asked [Colleague's name] to cover any urgent tasks while I'm away. If anything urgent comes up, I can be reached at [Phone number].

Thank you for your understanding.

Best regards,
[Your name]''',
    ),
    tips: [
      'แจ้งให้เร็วที่สุด ก่อนเวลาเข้างาน',
      'ลาป่วยตั้งแต่ 3 วันทำงานขึ้นไป นายจ้างอาจขอใบรับรองแพทย์ เก็บใบไว้ด้วย',
      'ไม่จำเป็นต้องเล่าอาการละเอียด บอกสั้น ๆ ก็พอ',
    ],
  ),
  EmailTemplate(
    title: 'ลากิจ',
    description: 'ขอลาเพื่อทำธุระส่วนตัว',
    category: EmailCategory.leave,
    thai: EmailContent(
      subject: 'ขอลากิจ วันที่ [วันที่ลา]',
      body: '''เรียน คุณ[ชื่อหัวหน้า]

ดิฉัน/ผม [ชื่อของคุณ] ขออนุญาตลากิจในวันที่ [วันที่ลา] เพื่อ[เหตุผล]

ได้เตรียมงานในส่วนที่รับผิดชอบไว้เรียบร้อยแล้ว และจะติดตามงานต่อทันทีเมื่อกลับมาทำงาน

จึงเรียนมาเพื่อโปรดพิจารณา

ขอแสดงความนับถือ
[ชื่อของคุณ]''',
    ),
    english: EmailContent(
      subject: 'Personal Leave Request – [Date]',
      body: '''Dear [Manager's name],

I would like to request personal leave on [Date] to [Reason].

I have made sure my current tasks are up to date and will follow up on anything pending as soon as I'm back.

Please let me know if this works for you.

Best regards,
[Your name]''',
    ),
    tips: [
      'ขอลาล่วงหน้าตามระเบียบบริษัท อย่าแจ้งกระชั้นชิด',
      'เช็กในคู่มือพนักงานว่าลากิจได้ปีละกี่วัน และได้รับค่าจ้างไหม',
    ],
  ),
  EmailTemplate(
    title: 'ลาพักร้อน',
    description: 'ขอใช้วันหยุดพักผ่อนประจำปี',
    category: EmailCategory.leave,
    thai: EmailContent(
      subject: 'ขอลาพักร้อน วันที่ [วันที่เริ่ม] – [วันที่สิ้นสุด]',
      body: '''เรียน คุณ[ชื่อหัวหน้า]

ดิฉัน/ผม [ชื่อของคุณ] ขออนุญาตลาพักร้อนตั้งแต่วันที่ [วันที่เริ่ม] ถึงวันที่ [วันที่สิ้นสุด] รวม [จำนวนวัน] วัน

ระหว่างที่ลา ได้มอบหมายให้คุณ[ชื่อผู้ดูแลงานแทน]ดูแลงานแทน และจะส่งงานที่ค้างให้เรียบร้อยก่อนวันลา

จึงเรียนมาเพื่อโปรดพิจารณาอนุมัติ

ขอแสดงความนับถือ
[ชื่อของคุณ]''',
    ),
    english: EmailContent(
      subject: 'Annual Leave Request – [Start date] to [End date]',
      body: '''Dear [Manager's name],

I would like to request annual leave from [Start date] to [End date] ([Number of days] days).

I will complete my pending tasks before I leave, and [Colleague's name] has agreed to cover for me while I'm away.

Please let me know if you approve.

Best regards,
[Your name]''',
    ),
    tips: [
      'ขอล่วงหน้าอย่างน้อย 1–2 สัปดาห์ หลีกเลี่ยงช่วงที่งานยุ่ง',
      'ตั้ง auto-reply (Out of Office) ก่อนลาด้วย',
    ],
  ),

  // ───────────── ระหว่างทำงาน ─────────────
  EmailTemplate(
    title: 'ติดตามงาน',
    description: 'ทวงถามงานหรือคำตอบอย่างสุภาพ',
    category: EmailCategory.work,
    thai: EmailContent(
      subject: 'ติดตาม: [เรื่อง]',
      body: '''เรียน คุณ[ชื่อผู้รับ]

ขออนุญาตติดตามเรื่อง [เรื่อง] ที่ได้ส่งอีเมลไปเมื่อวันที่ [วันที่ส่งครั้งก่อน]

เนื่องจากต้องใช้ข้อมูลส่วนนี้ภายในวันที่ [วันที่ต้องการ] จึงขอรบกวนช่วยตอบกลับภายในวันดังกล่าวครับ/ค่ะ หากมีข้อสงสัยหรือต้องการข้อมูลเพิ่มเติม แจ้งได้เลยครับ/ค่ะ

ขอบคุณครับ/ค่ะ
[ชื่อของคุณ]''',
    ),
    english: EmailContent(
      subject: 'Follow-up: [Topic]',
      body: '''Hi [Recipient's name],

I'm following up on my email from [Previous date] regarding [Topic].

I'd appreciate it if you could get back to me by [Deadline], as I need this information to move forward. Please let me know if you need anything from my side.

Thank you,
[Your name]''',
    ),
    tips: [
      'รอสัก 2–3 วันทำงานก่อนติดตาม',
      'ตอบกลับในอีเมลเดิม (Reply) ผู้รับจะได้เห็นเรื่องที่คุยไว้',
      'บอกเดดไลน์ชัด ๆ ว่าต้องการเมื่อไร',
    ],
  ),
  EmailTemplate(
    title: 'ขอเลื่อนส่งงาน',
    description: 'แจ้งว่าส่งงานไม่ทัน พร้อมเสนอวันใหม่',
    category: EmailCategory.work,
    thai: EmailContent(
      subject: 'ขอเลื่อนกำหนดส่ง [ชื่องาน]',
      body: '''เรียน คุณ[ชื่อหัวหน้า]

ขออนุญาตแจ้งว่า [ชื่องาน] ที่กำหนดส่งวันที่ [กำหนดส่งเดิม] อาจไม่ทันตามกำหนด เนื่องจาก[สาเหตุ]

ขณะนี้งานคืบหน้าไปแล้วประมาณ [ความคืบหน้า] จึงขอเลื่อนกำหนดส่งเป็นวันที่ [กำหนดส่งใหม่] ครับ/ค่ะ

ขออภัยในความล่าช้า หากต้องการให้ส่งบางส่วนก่อน แจ้งได้เลยครับ/ค่ะ

ขอแสดงความนับถือ
[ชื่อของคุณ]''',
    ),
    english: EmailContent(
      subject: 'Request to Extend Deadline – [Task name]',
      body: '''Dear [Manager's name],

I wanted to let you know that [Task name], due on [Original deadline], may be delayed because [Reason].

I have completed about [Progress] so far and would like to request an extension to [New deadline].

I apologize for the delay. I'm happy to share what I have so far if that would help.

Best regards,
[Your name]''',
    ),
    tips: [
      'แจ้งทันทีที่รู้ว่าไม่ทัน อย่ารอจนถึงวันส่ง',
      'บอกความคืบหน้าและวันใหม่ที่ทำได้จริง',
    ],
  ),
  EmailTemplate(
    title: 'ขอนัดประชุม',
    description: 'ขอเวลาคุยงานกับหัวหน้าหรือทีม',
    category: EmailCategory.work,
    thai: EmailContent(
      subject: 'ขอนัดประชุมเรื่อง [หัวข้อ]',
      body: '''เรียน คุณ[ชื่อผู้รับ]

ขออนุญาตนัดประชุมเรื่อง [หัวข้อ] ประมาณ [ระยะเวลา] นาที เพื่อ[วัตถุประสงค์]

ช่วงเวลาที่สะดวก:
- [ตัวเลือกเวลา 1]
- [ตัวเลือกเวลา 2]

หากเวลาดังกล่าวไม่สะดวก แจ้งเวลาที่สะดวกได้เลยครับ/ค่ะ

ขอบคุณครับ/ค่ะ
[ชื่อของคุณ]''',
    ),
    english: EmailContent(
      subject: 'Meeting Request: [Topic]',
      body: '''Hi [Recipient's name],

Could we schedule a [Duration]-minute meeting to discuss [Topic]? I'd like to [Purpose].

I'm available at:
- [Time option 1]
- [Time option 2]

If neither works, please suggest a time that suits you.

Thank you,
[Your name]''',
    ),
    tips: [
      'เสนอเวลาให้เลือก 2–3 ช่วง ผู้รับจะตอบง่ายขึ้น',
      'บอกจุดประสงค์ของการประชุมให้ชัด',
    ],
  ),
  EmailTemplate(
    title: 'ส่งงาน / แนบไฟล์',
    description: 'ส่งงานพร้อมสรุปสั้น ๆ',
    category: EmailCategory.work,
    thai: EmailContent(
      subject: 'ส่ง[ชื่องาน]',
      body: '''เรียน คุณ[ชื่อผู้รับ]

ขอส่ง[ชื่องาน]ตามไฟล์แนบครับ/ค่ะ

สรุปสั้น ๆ:
- [ประเด็นที่ 1]
- [ประเด็นที่ 2]

หากต้องการแก้ไขส่วนไหน แจ้งได้เลยครับ/ค่ะ

ขอบคุณครับ/ค่ะ
[ชื่อของคุณ]''',
    ),
    english: EmailContent(
      subject: '[Task name] – Submission',
      body: '''Hi [Recipient's name],

Please find [Task name] attached.

Key points:
- [Point 1]
- [Point 2]

Let me know if you'd like any changes.

Best regards,
[Your name]''',
    ),
    tips: [
      'แนบไฟล์ก่อนพิมพ์เนื้อหา จะได้ไม่ลืมแนบ',
      'ตั้งชื่อไฟล์ให้สื่อความ เช่น Report_Q1_v2.pdf',
    ],
  ),

  // ───────────── หางาน ─────────────
  EmailTemplate(
    title: 'สมัครงาน',
    description: 'ส่งเรซูเม่สมัครตำแหน่งงาน',
    category: EmailCategory.job,
    thai: EmailContent(
      subject: 'สมัครงานตำแหน่ง [ชื่อตำแหน่ง] – [ชื่อของคุณ]',
      body: '''เรียน ฝ่ายบุคคล [ชื่อบริษัท]

ดิฉัน/ผม [ชื่อของคุณ] จบการศึกษาจาก[ชื่อมหาวิทยาลัย] สาขา[ชื่อสาขา] มีความประสงค์จะสมัครงานในตำแหน่ง [ชื่อตำแหน่ง] ที่ประกาศผ่าน [ช่องทางที่เห็นประกาศ]

ดิฉัน/ผมมีประสบการณ์ด้าน [ทักษะหรือประสบการณ์เด่น] ซึ่งเชื่อว่าจะเป็นประโยชน์ต่อตำแหน่งนี้ ได้แนบเรซูเม่และพอร์ตโฟลิโอมาพร้อมอีเมลนี้แล้ว

หวังเป็นอย่างยิ่งว่าจะได้รับโอกาสเข้ารับการสัมภาษณ์ จึงเรียนมาเพื่อโปรดพิจารณา

ขอแสดงความนับถือ
[ชื่อของคุณ]
[เบอร์โทร]''',
    ),
    english: EmailContent(
      subject: 'Application for [Position] – [Your name]',
      body: '''Dear Hiring Manager,

I am writing to apply for the [Position] role at [Company name], which I found on [Job board]. I recently graduated from [University] with a degree in [Major].

I have experience in [Key skills or experience], which I believe would help me contribute to your team. Please find my resume and portfolio attached.

I look forward to the opportunity to discuss my application with you.

Best regards,
[Your name]
[Phone number]''',
    ),
    tips: [
      'ตั้งชื่อไฟล์เรซูเม่เป็นชื่อตัวเอง เช่น Resume_Somchai.pdf',
      'ใช้อีเมลที่ดูเป็นทางการ (ชื่อ-นามสกุล) ไม่ใช่ชื่อเล่นสมัยเรียน',
      'ปรับเนื้อหาให้ตรงกับแต่ละตำแหน่ง อย่าส่งฉบับเดียวกันทุกที่',
    ],
  ),
  EmailTemplate(
    title: 'ขอบคุณหลังสัมภาษณ์',
    description: 'ส่งภายใน 24 ชม. หลังสัมภาษณ์',
    category: EmailCategory.job,
    thai: EmailContent(
      subject: 'ขอบคุณสำหรับการสัมภาษณ์ตำแหน่ง [ชื่อตำแหน่ง]',
      body: '''เรียน คุณ[ชื่อผู้สัมภาษณ์]

ขอขอบคุณที่สละเวลาให้ดิฉัน/ผมเข้าสัมภาษณ์ในตำแหน่ง [ชื่อตำแหน่ง] เมื่อวันที่ [วันที่สัมภาษณ์]

ดิฉัน/ผมประทับใจเรื่อง [สิ่งที่ประทับใจจากการคุย] และยิ่งมั่นใจว่าอยากร่วมงานกับ [ชื่อบริษัท]

หากต้องการข้อมูลเพิ่มเติม ติดต่อได้ตลอดเวลาครับ/ค่ะ

ขอแสดงความนับถือ
[ชื่อของคุณ]''',
    ),
    english: EmailContent(
      subject: 'Thank You – [Position] Interview',
      body: '''Dear [Interviewer's name],

Thank you for taking the time to meet with me on [Interview date] to discuss the [Position] role.

I especially enjoyed learning about [Something from the conversation], and I'm even more excited about the opportunity to join [Company name].

Please let me know if you need any further information.

Best regards,
[Your name]''',
    ),
    tips: [
      'ส่งภายใน 24 ชั่วโมงหลังสัมภาษณ์',
      'พูดถึงเรื่องที่คุยกันจริง ๆ จะดูจริงใจกว่าข้อความทั่วไป',
    ],
  ),
  EmailTemplate(
    title: 'ตอบรับข้อเสนองาน',
    description: 'ยืนยันรับงานและวันเริ่มงาน',
    category: EmailCategory.job,
    thai: EmailContent(
      subject: 'ตอบรับข้อเสนองานตำแหน่ง [ชื่อตำแหน่ง]',
      body: '''เรียน คุณ[ชื่อผู้รับ]

ขอบคุณสำหรับข้อเสนองานในตำแหน่ง [ชื่อตำแหน่ง] ดิฉัน/ผมยินดีตอบรับข้อเสนอ โดยมีรายละเอียดดังนี้

- เงินเดือน: [เงินเดือน] บาท
- วันเริ่มงาน: [วันเริ่มงาน]

รบกวนแจ้งเอกสารที่ต้องเตรียมในวันเริ่มงานด้วยครับ/ค่ะ

ขอแสดงความนับถือ
[ชื่อของคุณ]''',
    ),
    english: EmailContent(
      subject: 'Job Offer Acceptance – [Position]',
      body: '''Dear [Recipient's name],

Thank you for offering me the [Position] role. I'm pleased to accept the offer under the following terms:

- Salary: [Salary] THB per month
- Start date: [Start date]

Could you please let me know what documents I should prepare for my first day?

I look forward to joining the team.

Best regards,
[Your name]''',
    ),
    tips: [
      'สรุปเงินเดือนและวันเริ่มงานไว้ในอีเมล เป็นหลักฐานเป็นลายลักษณ์อักษร',
      'อ่านสัญญาจ้างให้ครบก่อนเซ็น โดยเฉพาะระยะทดลองงานและเงื่อนไขการลาออก',
    ],
  ),

  // ───────────── เงินเดือนและลาออก ─────────────
  EmailTemplate(
    title: 'ขอคุยเรื่องปรับเงินเดือน',
    description: 'ขอนัดคุยเรื่องเงินเดือนกับหัวหน้า',
    category: EmailCategory.career,
    thai: EmailContent(
      subject: 'ขอนัดคุยเรื่องการประเมินผลและค่าตอบแทน',
      body: '''เรียน คุณ[ชื่อหัวหน้า]

ขออนุญาตนัดเวลาประมาณ 30 นาที เพื่อพูดคุยเรื่องผลการทำงานและค่าตอบแทนของดิฉัน/ผม

ตลอด [ระยะเวลาที่ทำงาน] ที่ผ่านมา ดิฉัน/ผมได้รับผิดชอบงาน [ผลงานเด่น] และอยากขอคำแนะนำเรื่องการเติบโตในตำแหน่งนี้ด้วย

สะดวกช่วงไหน แจ้งได้เลยครับ/ค่ะ

ขอแสดงความนับถือ
[ชื่อของคุณ]''',
    ),
    english: EmailContent(
      subject: 'Request to Discuss Performance and Compensation',
      body: '''Dear [Manager's name],

Could we schedule about 30 minutes to discuss my performance and compensation?

Over the past [Time in role], I have [Key achievements], and I'd also appreciate your guidance on how I can continue to grow in this role.

Please let me know a time that works for you.

Best regards,
[Your name]''',
    ),
    tips: [
      'ใช้อีเมลแค่ขอนัด ตัวเลขเงินเดือนไว้คุยต่อหน้า',
      'เตรียมผลงานเป็นตัวเลขไปด้วย เช่น ลดเวลางานได้ 20%',
      'ดูหน้า "ต่อรองเงินเดือน" ในแอปประกอบ',
    ],
  ),
  EmailTemplate(
    title: 'จดหมายลาออก',
    description: 'แจ้งลาออกอย่างมืออาชีพ',
    category: EmailCategory.career,
    thai: EmailContent(
      subject: 'แจ้งความประสงค์ลาออก – [ชื่อของคุณ]',
      body: '''เรียน คุณ[ชื่อหัวหน้า]

ดิฉัน/ผม [ชื่อของคุณ] ตำแหน่ง [ตำแหน่ง] ขอแจ้งความประสงค์ลาออกจากบริษัท โดยวันทำงานวันสุดท้ายคือวันที่ [วันทำงานวันสุดท้าย]

ขอขอบคุณสำหรับโอกาสและประสบการณ์ที่ได้รับตลอดเวลาที่ทำงานที่นี่ ก่อนวันสุดท้าย ดิฉัน/ผมจะส่งมอบงานให้เรียบร้อย และพร้อมช่วยสอนงานผู้ที่มารับช่วงต่อ

ขอแสดงความนับถือ
[ชื่อของคุณ]''',
    ),
    english: EmailContent(
      subject: 'Resignation – [Your name]',
      body: '''Dear [Manager's name],

Please accept this email as formal notice of my resignation from my position as [Position]. My last working day will be [Last working day].

Thank you for the opportunities and support during my time here. I will make sure all my work is handed over properly and I'm happy to help train my replacement.

Best regards,
[Your name]''',
    ),
    tips: [
      'เช็กสัญญาจ้างว่าต้องแจ้งล่วงหน้ากี่วัน',
      'บอกหัวหน้าด้วยตัวเองก่อน แล้วค่อยส่งอีเมลเป็นหลักฐาน',
      'ไม่ต้องบอกเหตุผลเชิงลบในอีเมล',
      'อย่าลืมขอหนังสือรับรองการทำงาน และเช็กเรื่องประกันสังคมหลังลาออก',
    ],
  ),
  // ───────────── เพิ่มเติม ─────────────
  EmailTemplate(
    title: 'ติดตามผลหลังส่งใบสมัคร',
    description: 'ถามความคืบหน้าเมื่อส่งใบสมัครไปแล้วเงียบ',
    category: EmailCategory.job,
    thai: EmailContent(
      subject: 'สอบถามความคืบหน้าการสมัครงานตำแหน่ง [ชื่อตำแหน่ง] – [ชื่อของคุณ]',
      body: '''เรียน ฝ่ายทรัพยากรบุคคล [ชื่อบริษัท]

ดิฉัน/ผม [ชื่อของคุณ] ได้ส่งใบสมัครตำแหน่ง [ชื่อตำแหน่ง] เมื่อวันที่ [วันที่สมัคร] ขออนุญาตสอบถามความคืบหน้าของการพิจารณาใบสมัครครับ/ค่ะ

ดิฉัน/ผมยังสนใจร่วมงานกับ [ชื่อบริษัท] เป็นอย่างมาก หากต้องการเอกสารหรือข้อมูลเพิ่มเติม ยินดีส่งให้ทันทีครับ/ค่ะ

ขอบคุณครับ/ค่ะ

ขอแสดงความนับถือ
[ชื่อของคุณ]
[เบอร์โทร]''',
    ),
    english: EmailContent(
      subject: 'Following up on my application for [Position] – [Your name]',
      body: '''Dear Hiring Team,

I applied for the [Position] role at [Company name] on [Application date] and wanted to follow up on the status of my application.

I am still very interested in joining [Company name]. Please let me know if you need any further information or documents from me.

Thank you for your time.

Best regards,
[Your name]
[Phone number]''',
    ),
    tips: [
      'รอประมาณ 1–2 สัปดาห์หลังส่งใบสมัครก่อนค่อยถาม',
      'ตอบกลับในอีเมลเดิมที่ส่งใบสมัครไป จะได้เห็นประวัติต่อกัน',
      'ถามครั้งเดียวพอ ถ้ายังเงียบหลังจากนั้น ไปโฟกัสที่สมัครที่อื่นต่อ',
    ],
  ),
  EmailTemplate(
    title: 'ขอเลื่อนวันสัมภาษณ์',
    description: 'ติดธุระวันนัดสัมภาษณ์ ขอเปลี่ยนวัน',
    category: EmailCategory.job,
    thai: EmailContent(
      subject: 'ขอเลื่อนนัดสัมภาษณ์ตำแหน่ง [ชื่อตำแหน่ง] – [ชื่อของคุณ]',
      body: '''เรียน คุณ[ชื่อผู้รับ]

ขอบคุณที่ให้โอกาสดิฉัน/ผมเข้าสัมภาษณ์ตำแหน่ง [ชื่อตำแหน่ง] ในวันที่ [วันที่นัดเดิม] ครับ/ค่ะ

ต้องขออภัยเป็นอย่างสูง เนื่องจาก[เหตุผล] ทำให้ไม่สามารถเข้าสัมภาษณ์ตามวันเวลาดังกล่าวได้ ขออนุญาตเลื่อนนัดเป็นวันเวลาต่อไปนี้ หากสะดวก
• [ตัวเลือกเวลา 1]
• [ตัวเลือกเวลา 2]

หากวันเวลาข้างต้นไม่สะดวก ดิฉัน/ผมยินดีปรับตามเวลาที่ท่านสะดวกครับ/ค่ะ

ขอแสดงความนับถือ
[ชื่อของคุณ]
[เบอร์โทร]''',
    ),
    english: EmailContent(
      subject: 'Request to reschedule interview – [Your name]',
      body: '''Dear [Recipient's name],

Thank you for inviting me to interview for the [Position] role on [Original date].

Unfortunately, due to [Reason], I am unable to attend at that time. Would it be possible to reschedule to one of the following?
• [Time option 1]
• [Time option 2]

If these do not suit you, I am happy to work around your schedule. I apologize for any inconvenience.

Best regards,
[Your name]
[Phone number]''',
    ),
    tips: [
      'แจ้งทันทีที่รู้ว่าไปไม่ได้ อย่างน้อย 1 วันก่อนนัด',
      'เสนอวันเวลาใหม่ไปเลย 2–3 ตัวเลือก คนรับจะตอบง่าย',
      'เลื่อนได้ครั้งเดียว ถ้าเลื่อนบ่อยจะดูไม่จริงจัง',
    ],
  ),
  EmailTemplate(
    title: 'ปฏิเสธข้อเสนองาน',
    description: 'ขอบคุณและปฏิเสธข้อเสนออย่างสุภาพ',
    category: EmailCategory.job,
    thai: EmailContent(
      subject: 'แจ้งผลการพิจารณาข้อเสนองานตำแหน่ง [ชื่อตำแหน่ง] – [ชื่อของคุณ]',
      body: '''เรียน คุณ[ชื่อผู้รับ]

ขอบคุณเป็นอย่างยิ่งสำหรับข้อเสนองานตำแหน่ง [ชื่อตำแหน่ง] และเวลาที่ทุกท่านให้ตลอดกระบวนการสัมภาษณ์ครับ/ค่ะ

หลังจากพิจารณาอย่างรอบคอบ ดิฉัน/ผมตัดสินใจรับข้อเสนอจากที่อื่นซึ่งตรงกับเป้าหมายในตอนนี้มากกว่า จึงขออนุญาตปฏิเสธข้อเสนอนี้ครับ/ค่ะ

ดิฉัน/ผมประทับใจ [ชื่อบริษัท] และทีมงานเป็นอย่างมาก หวังว่าจะมีโอกาสได้ร่วมงานกันในอนาคตครับ/ค่ะ

ขอแสดงความนับถือ
[ชื่อของคุณ]''',
    ),
    english: EmailContent(
      subject: 'Job offer for [Position] – [Your name]',
      body: '''Dear [Recipient's name],

Thank you very much for offering me the [Position] role, and for the time you and the team spent with me during the interviews.

After careful consideration, I have decided to accept another offer that is a closer fit for my goals at this time, so I must respectfully decline.

I was very impressed by [Company name] and hope our paths cross again in the future.

Best regards,
[Your name]''',
    ),
    tips: [
      'ตอบให้เร็ว บริษัทจะได้เสนองานให้คนอื่นต่อ',
      'ไม่ต้องบอกชื่อบริษัทที่เลือกหรือตัวเลขเงินเดือน บอกเหตุผลกว้างๆ พอ',
      'เขียนให้ดี วันหน้าอาจได้กลับมาสมัครที่นี่อีก',
    ],
  ),
  EmailTemplate(
    title: 'ขอหนังสือรับรอง',
    description: 'ขอหนังสือรับรองเงินเดือนหรือการทำงานจาก HR',
    category: EmailCategory.career,
    thai: EmailContent(
      subject: 'ขอหนังสือรับรอง[ประเภทหนังสือ] – [ชื่อของคุณ]',
      body: '''เรียน ฝ่ายทรัพยากรบุคคล

ดิฉัน/ผม [ชื่อของคุณ] ตำแหน่ง [ตำแหน่ง] แผนก [แผนก] ขอความกรุณาออกหนังสือรับรอง[ประเภทหนังสือ] จำนวน [จำนวน] ฉบับ เพื่อใช้ประกอบ[วัตถุประสงค์] ครับ/ค่ะ

รายละเอียด
• ภาษา: [ภาษาไทยหรืออังกฤษ]
• ต้องการรับภายในวันที่: [วันที่ต้องการ]

ขอบคุณครับ/ค่ะ

ขอแสดงความนับถือ
[ชื่อของคุณ]''',
    ),
    english: EmailContent(
      subject: 'Request for [Type of letter] – [Your name]',
      body: '''Dear HR Team,

I would like to request [Number of copies] copy/copies of a [Type of letter] for [Purpose].

Details
• Name: [Your name]
• Position: [Position]
• Language: [Thai or English]
• Needed by: [Date needed]

Thank you for your help.

Best regards,
[Your name]''',
    ),
    tips: [
      'หนังสือรับรองเงินเดือน ใช้กู้เงิน ขอบัตรเครดิต ทำวีซ่า หรือเช่าคอนโด ส่วนหนังสือรับรองการทำงาน ใช้ยืนยันว่าทำงานที่นี่จริง',
      'ถามที่ที่จะยื่นก่อนว่าต้องการแบบไหน ภาษาอะไร และอายุเอกสารกี่วัน',
      'บางบริษัทใช้เวลา 3–5 วันทำการ ขอล่วงหน้า',
    ],
  ),
  EmailTemplate(
    title: 'ขอทำงานจากที่บ้าน',
    description: 'แจ้งขอ Work from home เป็นวัน ๆ',
    category: EmailCategory.leave,
    thai: EmailContent(
      subject: 'ขอทำงานจากที่บ้าน วันที่ [วันที่]',
      body: '''เรียน คุณ[ชื่อหัวหน้า]

ดิฉัน/ผมขออนุญาตทำงานจากที่บ้านในวันที่ [วันที่] เนื่องจาก[เหตุผล] ครับ/ค่ะ

วันนั้นจะออนไลน์ตามเวลาทำงานปกติ ติดต่อได้ทาง [ช่องทางติดต่อ] และจะเข้าประชุมออนไลน์ตามนัดเดิมทั้งหมด งานที่ต้องส่งวันนั้นจะส่งตามกำหนดครับ/ค่ะ

ขอบคุณครับ/ค่ะ

[ชื่อของคุณ]''',
    ),
    english: EmailContent(
      subject: 'Work from home request – [Date]',
      body: '''Hi [Manager's name],

I'd like to work from home on [Date] because [Reason].

I will be online during normal working hours and reachable on [Contact channel]. I will join all scheduled meetings online, and nothing due that day will be affected.

Thank you,
[Your name]''',
    ),
    tips: [
      'เช็กนโยบาย WFH ของบริษัทก่อน บางที่ต้องขอผ่านระบบ HR ด้วย',
      'ขอล่วงหน้าอย่างน้อย 1 วัน ยกเว้นเหตุฉุกเฉิน',
      'วันที่ทำจากบ้าน ตอบข้อความให้เร็วกว่าปกติ ให้ทีมรู้ว่าติดต่อได้',
    ],
  ),
  EmailTemplate(
    title: 'ขอโทษและแจ้งแก้ไขงาน',
    description: 'ทำงานผิดพลาด แจ้งว่าเกิดอะไรขึ้นและแก้แล้ว',
    category: EmailCategory.work,
    thai: EmailContent(
      subject: 'แจ้งแก้ไข [ชื่องาน]',
      body: '''เรียน คุณ[ชื่อผู้รับ]

ดิฉัน/ผมขอแจ้งว่า [ชื่องาน] ที่ส่งไปเมื่อ [วันที่ส่ง] มีข้อผิดพลาดในส่วน [สิ่งที่ผิด] ต้องขออภัยมา ณ ที่นี้ครับ/ค่ะ

ขณะนี้ได้แก้ไขเรียบร้อยแล้ว และได้แนบไฟล์ฉบับแก้ไขมาพร้อมอีเมลนี้ สิ่งที่เปลี่ยนคือ [สิ่งที่แก้]

ครั้งต่อไปดิฉัน/ผมจะ[วิธีป้องกัน] เพื่อไม่ให้เกิดซ้ำครับ/ค่ะ

ขอแสดงความนับถือ
[ชื่อของคุณ]''',
    ),
    english: EmailContent(
      subject: 'Correction: [Task name]',
      body: '''Dear [Recipient's name],

I wanted to let you know that the [Task name] I sent on [Date sent] contained an error in [What was wrong]. I apologize for this.

I have corrected it and attached the updated version. The change is: [What was changed].

To avoid this in the future, I will [How you will prevent it].

Best regards,
[Your name]''',
    ),
    tips: [
      'แจ้งเองทันทีที่รู้ ดีกว่าให้คนอื่นมาเจอ',
      'บอกให้ครบ 3 อย่าง: ผิดตรงไหน แก้แล้วยังไง และจะกันไม่ให้เกิดซ้ำยังไง',
      'ขอโทษครั้งเดียวพอ ไม่ต้องขอโทษซ้ำหลายรอบ เน้นที่การแก้',
    ],
  ),
];
