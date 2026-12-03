# 💼 Jobber Starter Pack

[![CI](https://github.com/Lafrongsure/Jobber-Starter-Pack/actions/workflows/ci.yml/badge.svg)](https://github.com/Lafrongsure/Jobber-Starter-Pack/actions/workflows/ci.yml)

🌐 **Live demo:** https://lafrongsure.github.io/Jobber-Starter-Pack/

> แอปผู้ช่วยเด็กจบใหม่ — รู้เรื่องเงินเดือน ภาษี ประกันสังคม และการทำงาน ตั้งแต่วันแรกที่เริ่มงาน

**Jobber Starter Pack** helps Thai fresh graduates navigate their first job: calculate net salary and income tax, understand social security, plan their money, and communicate professionally at work.

Most new graduates in Thailand start their first job without knowing how income tax is calculated, why social security is deducted from their salary, or how to write a proper work email. This app puts those answers in one place.

> 🚧 **Status:** in active development — see [Roadmap](#-roadmap)

---

## 📸 Screenshots

| Home | Checklist | Resume builder | Net salary |
|---|---|---|---|
| <img src="docs/screenshots/home.png" width="200"> | <img src="docs/screenshots/checklist.png" width="200"> | <img src="docs/screenshots/resume.png" width="200"> | <img src="docs/screenshots/salary.png" width="200"> |

---|---|---|---|
| ![](docs/screenshots/dashboard.png) | ![](docs/screenshots/salary.png) | ![](docs/screenshots/tax.png) | ![](docs/screenshots/checklist.png) |

---

## ✨ Features

The home screen shows a **Suggested for you** row (based on your profile and the time of year, e.g. tax filing in Jan–Apr), upcoming-deadline cards, a search bar, and 6 categories of at most 6 tools each — **Job hunting · Starting a job · Salary & savings · Tax · Social security · Rights & law**.

| | Feature | Description |
|---|---|---|
| ✅ | **Post-graduation checklist** | 25 to-dos from graduation to your first tax return, filtered by your profile (job seeker / employee / freelancer, student loan, military service). Progress is saved and each item links to the right tool |
| 📅 | **Add deadlines to your calendar** | One tap adds yearly deadlines (tax filing, student loan, military selection) to Google Calendar as recurring all-day events |
| 👋 | **First-run welcome** | A 3-step intro that sets up your profile and takes you to the checklist |
| ⏰ | **Deadline reminders** | Yearly deadlines (tax filing, 50 Tawi, year-end deductions, military selection, student loan) appear on the home screen when they are coming up |
| 👤 | **Profile** | Saved on device; personalises the checklist and pre-fills your salary |
| 💰 | **Net salary calculator** | Monthly take-home pay after social security and estimated income tax |
| 🧾 | **Income tax planner** | Thai progressive tax brackets, employment expense deduction, personal allowance and other deductions |
| 🧮 | **Tax deduction planner** | Enter insurance, PVD, RMF, Thai ESG, parents' support etc. to see how much tax you save, which items hit their caps, and how much room is left |
| 🏥 | **Social security** | Employee & employer contributions using the 2026–2028 wage ceiling (17,500 THB), with the future ceilings built in |
| 🦷 | **Using your social security** | Dental (900 THB/yr, separate wisdom-tooth budget), free health checks, changing hospital, what happens when you leave a job |
| 📊 | **Financial planning** | Split your salary into essentials, savings, investment and lifestyle |
| 📈 | **Investment basics** | Getting started with investing as a first jobber |
| 💳 | **Credit & debt** | Understanding debt and credit |
| 🤝 | **Salary negotiation** | How to prepare and negotiate your first salary |
| 📄 | **Payslip reader** | Understand every line on your payslip |
| ✉️ | **Work email templates** | 12 ready-to-use emails in Thai & English (sick leave, follow-up, resignation, job application…) — fill in the blanks and copy |
| ⚖️ | **Labor law guide** | Pick a situation (laid off, unpaid salary, forced OT, pressured to resign…) to see the relevant sections of the Labor Protection Act and what to do next; basic rights; severance pay calculator |
| 💼 | **Probation guide** | Rights during probation, the 119/120-day severance rule, notice when you don't pass, and how to pass |
| 🚪 | **Resigning & changing jobs** | Notice period, what to ask for before your last day, unused annual leave, provident fund options, social security between jobs |
| 📤 | **Filing tax online** | Step-by-step e-Filing: PND 91 vs 90, what to prepare, entering your 50 Tawi, refunds via PromptPay |
| 🎤 | **Interview question bank** | Common questions for 9 career fields (TH/EN) with answer tips |
| 📝 | **Resume builder** | English resume form saved on device, 2 templates (Classic / Modern), export & share as PDF |
| ⏰ | **OT calculator** | Overtime and holiday pay at the legal rates (1.5× / 1× / 3×) |
| ⚖️ | **Job offer comparison** | Compare 2–3 offers by real monthly value: net pay incl. bonus, employer PVD, minus commute |
| 🏙️ | **Cost of living** | Can your salary cover rent, food and transport in Bangkok? Savings rate & rent warnings |
| 🧑‍💻 | **Freelance tax** | 3% withholding vs. actual tax — see if you pay more or get a refund |
| 🧾 | **Unemployment benefit** | How much social security pays per month if you resign or are laid off, eligibility, and what to do within 30 days |
| 🎓 | **Student loan (กยศ.) guide** | Grace period, first installment, employer deduction and where to check your balance |
| 📖 | **Workplace glossary** | KPI, Probation, PVD, 50 Tawi, ภ.ง.ด.91 and more — searchable |
| 🔗 | **Official links** | e-Filing, Social Security, unemployment registration, student loan, job boards, mental-health hotline |
| 🏠 | **First-time renting** | Tenant rights under the 2025 OCPB rental rules (utility pricing, deposit refund, landlord entry), what to check before signing, move-in and move-out |
| 🚨 | **Avoiding scams** | Fake job ads, mule accounts, callers impersonating officials, and what to do right away (AOC 1441, police online report) |
| 🌐 | **Thai / English** | Switch menus and buttons to English from the home screen (long-form content stays in Thai) |
| 📲 | **Install, share & backup** | Install to the home screen (PWA guide), share via QR code, and back up / move your data between devices |
| 🇬🇧 | **English at work** | Useful phrases for emails and the workplace |

Calculators are connected (salary → tax → deductions), remember your last inputs, and every tax, social-security and labor-law page shows the data year and a link to the official source.

---

## 🛠 Tech Stack

- **Mobile app:** Flutter (Material 3), Dart
- **Storage:** shared_preferences (on-device)
- **PDF:** pdf, printing
- **Fonts:** [IBM Plex Sans Thai Looped](https://fonts.google.com/specimen/IBM+Plex+Sans+Thai+Looped) for body text and [Mitr](https://fonts.google.com/specimen/Mitr) for headings (SIL Open Font License)
- **Themes:** a full color wheel with a brightness slider (any color, including white, grey and black), plus 7 suggested palettes (peach, mint, lavender, sky, classic indigo, grey, black), chosen on first launch or in Profile, with light/dark mode
- **Theme:** Material 3 with light / dark mode
- **Platforms:** Android, iOS, Web, macOS, Windows, Linux

```
lib/
├── app.dart                 # routes & theme
├── features/
│   ├── guide/               # student loan, glossary, official links
│   ├── more/                # install guide, share QR, backup
│   ├── interview/           # interview question bank
│   ├── resume/              # resume builder & PDF
│   ├── tools/               # OT, offers, cost of living, freelance tax
│   ├── checklist/           # post-graduation checklist
│   ├── profile/             # user profile (saved with shared_preferences)
│   ├── salary/              # net salary, payslip, negotiation
│   ├── tax/                 # tax calculator & tax profile
│   ├── social_security/     # contribution calculator
│   ├── financial_planning/
│   ├── investment/
│   ├── debt/
│   ├── email/               # work email templates
│   ├── labor/               # labor law guide & severance calculator
│   ├── english/
│   └── dashboard/
```

Each feature keeps its calculation logic in `domain/` separate from the UI in `presentation/`.
All yearly tax and social-security figures live in one file: `lib/core/config/thai_rates.dart`.

### 🧪 Tests

- **Unit tests** for every calculator (tax, deductions, social security, severance, OT, freelance tax, offers)
- **Widget tests** for key flows: salary calculation, checklist progress saved to device, and layouts at 1×, 1.5× and 2× text size

---

## 🚀 Getting Started

**Requirements:** Flutter SDK

```bash
flutter pub get
flutter run -d chrome   # or any device

# Run tests
flutter test
```

---

## 🗺 Roadmap

- [ ] 📲 Push notifications for deadlines (in-app reminders are done)

---

## ⚠️ Disclaimer

All calculations are estimates for learning purposes. Actual tax and social security amounts depend on individual circumstances — always check with the [Revenue Department](https://www.rd.go.th) and the [Social Security Office](https://www.sso.go.th).

---

Made with ❤️ for every Thai first jobber.
