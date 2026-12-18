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
  ResumeSample(
    emoji: '🏛️',
    field: 'รัฐศาสตร์ / รัฐประศาสนศาสตร์',
    fieldEn: 'Political science / Public administration',
    data: ResumeData(
      fullName: 'Thanawat Kittipong',
      headline: 'Policy & Public Affairs Graduate',
      email: 'thanawat.k@example.com',
      phone: '08x-xxx-xxxx',
      location: 'Bangkok, Thailand',
      links: 'linkedin.com/in/thanawat-k',
      summary:
          'Political Science graduate interested in public policy and how government services reach people. '
          'Interned at a district office and led a student research project on local budget transparency. '
          'Looking for a role in public affairs, policy research or a government agency.',
      experience: [
        ResumeEntry(
          title: 'Intern, Planning and Policy Section',
          organization: 'Example District Office',
          period: 'Jun - Jul 2025',
          details:
              'Summarised feedback from 400+ residents into a report for the district director\n'
              'Prepared slides and minutes for 6 community meetings\n'
              'Updated the public services information sheet used at the front desk',
        ),
      ],
      projects: [
        ResumeEntry(
          title: 'Local Budget Transparency Study (team of 4)',
          organization: 'Research Methods course',
          period: '2025',
          details:
              'Compared published budgets of 10 local administrations and scored how easy they were to find\n'
              'Interviewed 12 officials and residents; presented findings to faculty and student council',
        ),
        ResumeEntry(
          title: 'Model United Nations',
          organization: 'Delegate, Thailand MUN',
          period: '2024',
          details: 'Drafted a resolution on climate migration that passed committee vote',
        ),
      ],
      education: [
        ResumeEntry(
          title: 'B.A. Political Science (Public Administration)',
          organization: 'Example University',
          period: '2022 - 2026',
          details:
              'GPA 3.31\n'
              'Relevant courses: Public Policy Analysis, Local Government, Research Methods',
        ),
      ],
      skills: 'Policy research, Report writing, Public speaking, Interviewing, Microsoft Office, Canva',
      languages: 'Thai (Native), English (Intermediate - IELTS 6.0)',
      template: ResumeTemplate.classic,
      color: ResumeColor.indigo,
    ),
  ),
  ResumeSample(
    emoji: '⚖️',
    field: 'นิติศาสตร์',
    fieldEn: 'Law',
    data: ResumeData(
      fullName: 'Nattaya Wongsakul',
      headline: 'Law Graduate - Corporate & Labor Law',
      email: 'nattaya.w@example.com',
      phone: '08x-xxx-xxxx',
      location: 'Bangkok, Thailand',
      links: 'linkedin.com/in/nattaya-w',
      summary:
          'Law graduate with a strong interest in corporate and labor law. '
          'Completed an internship at a law firm drafting contracts and researching case law, and volunteered at a free legal clinic. '
          'Preparing for the Thai Bar exam and looking for a legal assistant or in-house legal role.',
      experience: [
        ResumeEntry(
          title: 'Legal Intern',
          organization: 'Example & Partners Law Office',
          period: 'Mar - May 2025',
          details:
              'Drafted first versions of 20+ employment and service contracts for lawyer review\n'
              'Researched Supreme Court decisions on termination and severance for 3 client cases\n'
              'Organised case files and court deadlines for a team of 4 lawyers',
        ),
        ResumeEntry(
          title: 'Volunteer',
          organization: 'University Legal Aid Clinic',
          period: '2023 - 2025',
          details: 'Explained basic tenant and labor rights to 50+ walk-in clients each semester',
        ),
      ],
      projects: [
        ResumeEntry(
          title: 'Moot Court Competition',
          organization: 'Team member, national round',
          period: '2024',
          details: 'Wrote the written submission and argued as counsel; team reached the semi-final',
        ),
      ],
      education: [
        ResumeEntry(
          title: 'LL.B. (Bachelor of Laws)',
          organization: 'Example University',
          period: '2022 - 2026',
          details:
              'GPA 3.28\n'
              'Relevant courses: Labor Law, Contract Law, Civil Procedure, Legal English',
        ),
      ],
      skills: 'Legal research, Contract drafting, Case analysis, Legal English, Microsoft Word, Client interviewing',
      languages: 'Thai (Native), English (Upper intermediate - TOEIC 820)',
      template: ResumeTemplate.classic,
      color: ResumeColor.charcoal,
    ),
  ),
  ResumeSample(
    emoji: '🌐',
    field: 'ศิลปศาสตร์ / ภาษา',
    fieldEn: 'Liberal arts / Languages',
    data: ResumeData(
      fullName: 'Kanokwan Jaroensuk',
      headline: 'Translator & Content Coordinator (Thai - English - Japanese)',
      email: 'kanokwan.j@example.com',
      phone: '08x-xxx-xxxx',
      location: 'Bangkok, Thailand',
      links: 'linkedin.com/in/kanokwan-j\nkanokwan-translates.example.com',
      summary:
          'English and Japanese major who loves helping people understand each other. '
          'Translated marketing and product content during an internship and run a small freelance translation service. '
          'Looking for a role in translation, localization or international coordination.',
      experience: [
        ResumeEntry(
          title: 'Localization Intern',
          organization: 'Example Travel Co., Ltd.',
          period: 'Jun - Aug 2025',
          details:
              'Translated 120+ pages of website and app content from English to Thai\n'
              'Built a shared glossary of 300 terms that cut review time for the team\n'
              'Coordinated with Japanese partners by email to confirm tour details',
        ),
      ],
      projects: [
        ResumeEntry(
          title: 'Freelance Translation',
          organization: 'Self-employed',
          period: '2024 - Present',
          details:
              'Translated documents and subtitles for 15+ clients with an average rating of 4.9/5\n'
              'Delivered every job on or before the agreed deadline',
          link: 'kanokwan-translates.example.com',
        ),
      ],
      education: [
        ResumeEntry(
          title: 'B.A. English (Minor in Japanese)',
          organization: 'Example University',
          period: '2022 - 2026',
          details:
              'GPA 3.55\n'
              'Exchange semester in Osaka, Japan (2024)',
        ),
      ],
      skills: 'Translation, Proofreading, Localization, Subtitling, Canva, Google Workspace',
      languages: 'Thai (Native), English (Fluent - IELTS 7.5), Japanese (JLPT N2)',
      template: ResumeTemplate.modern,
      color: ResumeColor.teal,
    ),
  ),
  ResumeSample(
    emoji: '🤝',
    field: 'สังคมวิทยา / สังคมสงเคราะห์',
    fieldEn: 'Sociology / Social work',
    data: ResumeData(
      fullName: 'Supitcha Rattanakorn',
      headline: 'Community Development & CSR Coordinator',
      email: 'supitcha.r@example.com',
      phone: '08x-xxx-xxxx',
      location: 'Chiang Mai, Thailand',
      links: 'linkedin.com/in/supitcha-r',
      summary:
          'Social Work graduate who enjoys working directly with communities. '
          'Completed fieldwork with a foundation supporting migrant children and ran a volunteer tutoring project. '
          'Looking for a role in an NGO, a foundation or a company CSR team.',
      experience: [
        ResumeEntry(
          title: 'Social Work Fieldwork Student',
          organization: 'Example Children Foundation',
          period: 'Jan - Apr 2025',
          details:
              'Supported case workers with home visits and needs assessments for 25 families\n'
              'Organised 4 weekend activities for 60+ children with local volunteers\n'
              'Wrote monthly progress reports for donors in Thai and English',
        ),
      ],
      projects: [
        ResumeEntry(
          title: 'Weekend Tutoring Project',
          organization: 'Founder, student volunteer club',
          period: '2023 - 2025',
          details:
              'Recruited and scheduled 30 university volunteers to tutor 80 primary school students\n'
              'Raised 45,000 THB in donations for learning materials',
        ),
      ],
      education: [
        ResumeEntry(
          title: 'B.S.W. Social Work',
          organization: 'Example University',
          period: '2022 - 2026',
          details:
              'GPA 3.40\n'
              'Relevant courses: Community Development, Case Management, Social Policy',
        ),
      ],
      skills: 'Community outreach, Case management, Event planning, Fundraising, Report writing, Google Sheets',
      languages: 'Thai (Native), English (Intermediate), Northern Thai dialect',
      template: ResumeTemplate.modern,
      color: ResumeColor.orange,
    ),
  ),
  ResumeSample(
    emoji: '🧠',
    field: 'จิตวิทยา',
    fieldEn: 'Psychology',
    data: ResumeData(
      fullName: 'Pattarapon Saetang',
      headline: 'HR & People Development Associate',
      email: 'pattarapon.s@example.com',
      phone: '08x-xxx-xxxx',
      location: 'Bangkok, Thailand',
      links: 'linkedin.com/in/pattarapon-s',
      summary:
          'Psychology graduate interested in how people learn and work together. '
          'Supported recruitment and onboarding during an HR internship and ran a survey study on student stress. '
          'Looking for an HR, training or people analytics role.',
      experience: [
        ResumeEntry(
          title: 'HR Intern',
          organization: 'Example Retail Co., Ltd.',
          period: 'Jun - Aug 2025',
          details:
              'Screened 200+ applications and scheduled 40 first-round interviews\n'
              'Redesigned the onboarding checklist; new staff rated their first week 4.6/5\n'
              'Analysed exit survey answers and summarised the top 3 reasons people left',
        ),
      ],
      projects: [
        ResumeEntry(
          title: 'Student Stress and Sleep Survey',
          organization: 'Senior research project',
          period: '2025',
          details:
              'Designed a questionnaire and collected responses from 320 students\n'
              'Analysed the results in SPSS and presented recommendations to student services',
        ),
      ],
      education: [
        ResumeEntry(
          title: 'B.A. Psychology',
          organization: 'Example University',
          period: '2022 - 2026',
          details:
              'GPA 3.47\n'
              'Relevant courses: Industrial-Organizational Psychology, Statistics, Counseling Skills',
        ),
      ],
      skills: 'Recruitment, Interviewing, Survey design, SPSS, Excel, Presentation',
      languages: 'Thai (Native), English (Intermediate - TOEIC 780)',
      template: ResumeTemplate.banner,
      color: ResumeColor.teal,
    ),
  ),
  ResumeSample(
    emoji: '📈',
    field: 'เศรษฐศาสตร์',
    fieldEn: 'Economics',
    data: ResumeData(
      fullName: 'Chayanon Phromma',
      headline: 'Economic & Business Analyst',
      email: 'chayanon.p@example.com',
      phone: '08x-xxx-xxxx',
      location: 'Bangkok, Thailand',
      links: 'linkedin.com/in/chayanon-p\ngithub.com/chayanon-econ',
      summary:
          'Economics graduate who likes turning data into clear answers for decision makers. '
          'Built forecasting models during a research internship and analyzed household survey data for a senior project. '
          'Looking for an analyst role in research, banking or consulting.',
      experience: [
        ResumeEntry(
          title: 'Research Intern',
          organization: 'Example Economic Research Institute',
          period: 'Jun - Aug 2025',
          details:
              'Cleaned and merged 10 years of provincial data for a regional growth report\n'
              'Built a simple forecasting model in Python used in the quarterly outlook\n'
              'Made 15 charts for the published report and its press slides',
        ),
      ],
      projects: [
        ResumeEntry(
          title: 'Household Debt and Income Analysis',
          organization: 'Python, Stata, Senior project',
          period: '2025',
          details:
              'Analysed national household survey data to study debt burden by age group\n'
              'Found that debt-to-income was highest for ages 25-34 and presented policy options',
          link: 'github.com/chayanon-econ/household-debt',
        ),
      ],
      education: [
        ResumeEntry(
          title: 'B.Econ. Economics',
          organization: 'Example University',
          period: '2022 - 2026',
          details:
              'GPA 3.52\n'
              'Relevant courses: Econometrics, Macroeconomics, Public Finance',
        ),
      ],
      skills: 'Excel, Python, Stata, SQL, Econometrics, Data visualization, Report writing',
      languages: 'Thai (Native), English (Upper intermediate - IELTS 6.5)',
      template: ResumeTemplate.modern,
      color: ResumeColor.maroon,
    ),
  ),
];
