import 'resume_data.dart';

/// เรซูเม่ตัวอย่างของเด็กจบใหม่ (บุคคลสมมติ) ไว้ดูเป็นแนวทางหรือใช้เป็นแบบเริ่มกรอก
class ResumeSample {
  final String emoji;
  final String field;
  final String fieldEn;
  final ResumeData data;

  const ResumeSample({
    required this.emoji,
    required this.field,
    required this.fieldEn,
    required this.data,
  });
}

const resumeSamples = [
  ResumeSample(
    emoji: '💻',
    field: 'คอมพิวเตอร์ / ไอที',
    fieldEn: 'Computer science / IT',
    data: ResumeData(
      fullName: 'Pimchanok Srisuk',
      headline: 'Junior Software Developer',
      email: 'pimchanok.s@example.com',
      phone: '08x-xxx-xxxx',
      location: 'Bangkok, Thailand',
      links: 'github.com/pimchanok-dev\nlinkedin.com/in/pimchanok-s',
      summary:
          'Computer Science graduate who enjoys building mobile and web apps that solve everyday problems. '
          'Completed a 3-month internship shipping features to production and built a Flutter app used by classmates. '
          'Looking for a junior developer role where I can grow in a product team.',
      experience: [
        ResumeEntry(
          title: 'Software Engineer Intern',
          organization: 'Example Tech Co., Ltd.',
          period: 'Jun - Aug 2025',
          details:
              'Built 4 screens of the company mobile app in Flutter, released to 20,000+ users\n'
              'Wrote unit tests that raised coverage of the payment module from 40% to 75%\n'
              'Fixed 15+ bugs reported by the QA team within the sprint deadline',
        ),
      ],
      projects: [
        ResumeEntry(
          title: 'Campus Lost & Found App',
          organization: 'Flutter, Firebase',
          period: '2025',
          details:
              'Mobile app for posting and finding lost items on campus, used by 300+ students\n'
              'Added image upload and push notifications; average match time fell to 2 days',
        ),
        ResumeEntry(
          title: 'Co-op Application System (team of 5)',
          organization: 'Java Spring Boot, React, MySQL',
          period: '2025',
          details:
              'Designed the database and REST API for student applications and approvals\n'
              'Led weekly stand-ups and kept the team on a 10-week schedule',
        ),
      ],
      education: [
        ResumeEntry(
          title: 'B.Sc. Computer Science',
          organization: 'Example University',
          period: '2022 - 2026',
          details:
              'GPA 3.42\n'
              'Relevant courses: Data Structures, Operating Systems, Database Systems',
        ),
      ],
      skills: 'Flutter, Dart, Java, Python, SQL, Git, REST APIs, Firebase',
      languages: 'Thai (Native), English (Intermediate - TOEIC 750)',
      template: ResumeTemplate.modern,
      color: ResumeColor.indigo,
    ),
  ),
  ResumeSample(
    emoji: '📣',
    field: 'บริหารธุรกิจ / การตลาด',
    fieldEn: 'Business / marketing',
    data: ResumeData(
      fullName: 'Thanakorn Wongsa',
      headline: 'Digital Marketing Graduate',
      email: 'thanakorn.w@example.com',
      phone: '08x-xxx-xxxx',
      location: 'Bangkok, Thailand',
      links: 'linkedin.com/in/thanakorn-w',
      summary:
          'Business Administration graduate majoring in Marketing, with hands-on experience running social media campaigns. '
          'Comfortable with data: I track results, test ideas and report what worked. '
          'Seeking an entry-level digital marketing role.',
      experience: [
        ResumeEntry(
          title: 'Marketing Intern',
          organization: 'Example Retail Co., Ltd.',
          period: 'Jun - Sep 2025',
          details:
              'Planned and posted content for Facebook and TikTok; followers grew 35% in 3 months\n'
              'Ran A/B tests on ad images that cut cost per click by 20%\n'
              'Prepared a weekly performance report for the marketing manager',
        ),
        ResumeEntry(
          title: 'Part-time Sales Assistant',
          organization: 'Example Cafe',
          period: '2023 - 2024',
          details:
              'Served 100+ customers per shift and handled cash closing\n'
              'Suggested a loyalty stamp card that increased repeat visits',
        ),
      ],
      projects: [
        ResumeEntry(
          title: 'Faculty Open House Campaign',
          organization: 'Student Committee',
          period: '2024',
          details:
              'Led a team of 8 to promote the event online; registrations up 40% on the previous year',
        ),
      ],
      education: [
        ResumeEntry(
          title: 'BBA in Marketing',
          organization: 'Example University',
          period: '2022 - 2026',
          details: 'GPA 3.21\nActivities: Marketing Club (Vice President)',
        ),
      ],
      skills: 'Content planning, Meta Ads, TikTok, Canva, Google Analytics, Excel, Presentation',
      languages: 'Thai (Native), English (Good)',
      template: ResumeTemplate.banner,
      color: ResumeColor.maroon,
    ),
  ),
  ResumeSample(
    emoji: '📊',
    field: 'บัญชี / การเงิน',
    fieldEn: 'Accounting / finance',
    data: ResumeData(
      fullName: 'Kanokwan Chaiyaporn',
      headline: 'Accounting Graduate',
      email: 'kanokwan.c@example.com',
      phone: '08x-xxx-xxxx',
      location: 'Nonthaburi, Thailand',
      links: 'linkedin.com/in/kanokwan-c',
      summary:
          'Accounting graduate with internship experience in accounts payable and month-end closing. '
          'Detail-oriented, accurate with numbers and comfortable with Excel. '
          'Aiming to work toward becoming a Certified Public Accountant.',
      experience: [
        ResumeEntry(
          title: 'Accounting Intern',
          organization: 'Example Audit Office',
          period: 'May - Jul 2025',
          details:
              'Recorded 300+ invoices per month and matched them with purchase orders\n'
              'Prepared bank reconciliations for 3 client companies\n'
              'Helped prepare withholding tax forms and supporting documents',
        ),
      ],
      projects: [
        ResumeEntry(
          title: 'Small Business Bookkeeping (volunteer)',
          organization: 'Community project',
          period: '2024',
          details:
              'Set up a simple income and expense sheet for 5 local shops\n'
              'Trained owners to record daily sales and read a monthly summary',
        ),
      ],
      education: [
        ResumeEntry(
          title: 'Bachelor of Accountancy',
          organization: 'Example University',
          period: '2022 - 2026',
          details: 'GPA 3.55 (First-Class Honours expected)',
        ),
      ],
      skills: 'Financial statements, Thai tax basics, Excel (VLOOKUP, PivotTable), Express, Attention to detail',
      languages: 'Thai (Native), English (Intermediate)',
      template: ResumeTemplate.classic,
      color: ResumeColor.teal,
    ),
  ),
  ResumeSample(
    emoji: '⚙️',
    field: 'วิศวกรรม',
    fieldEn: 'Engineering',
    data: ResumeData(
      fullName: 'Nattapong Kaewdee',
      headline: 'Mechanical Engineering Graduate',
      email: 'nattapong.k@example.com',
      phone: '08x-xxx-xxxx',
      location: 'Chonburi, Thailand',
      links: 'linkedin.com/in/nattapong-k',
      summary:
          'Mechanical Engineering graduate with a factory internship in maintenance and process improvement. '
          'Practical, safety-minded and used to working with technicians on the shop floor. '
          'Looking for a junior engineer role in manufacturing.',
      experience: [
        ResumeEntry(
          title: 'Maintenance Engineering Intern',
          organization: 'Example Manufacturing Co., Ltd.',
          period: 'Jun - Aug 2025',
          details:
              'Tracked downtime of 12 machines and found the top 3 causes of stoppages\n'
              'Proposed a preventive maintenance checklist that reduced downtime by 15%\n'
              'Updated technical drawings in AutoCAD for 2 production lines',
        ),
      ],
      projects: [
        ResumeEntry(
          title: 'Senior Project: Solar Dryer for Farm Produce',
          organization: 'Team of 3',
          period: '2025 - 2026',
          details:
              'Designed and built a prototype that dried bananas 30% faster than open-air drying\n'
              'Presented results at the faculty engineering exhibition',
        ),
      ],
      education: [
        ResumeEntry(
          title: 'B.Eng. Mechanical Engineering',
          organization: 'Example University',
          period: '2022 - 2026',
          details: 'GPA 3.05',
        ),
      ],
      skills: 'AutoCAD, SolidWorks, Preventive maintenance, Root cause analysis, Excel',
      languages: 'Thai (Native), English (Intermediate)',
      template: ResumeTemplate.banner,
      color: ResumeColor.charcoal,
    ),
  ),
];
