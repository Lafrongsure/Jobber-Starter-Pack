# 💼 Jobber Starter Pack

[![CI](https://github.com/Lafrongsure/Jobber-Starter-Pack/actions/workflows/ci.yml/badge.svg)](https://github.com/Lafrongsure/Jobber-Starter-Pack/actions/workflows/ci.yml)

🌐 **Live demo:** https://lafrongsure.github.io/Jobber-Starter-Pack/

> แอปผู้ช่วยเด็กจบใหม่ — รู้เรื่องเงินเดือน ภาษี ประกันสังคม และการทำงาน ตั้งแต่วันแรกที่เริ่มงาน

**Jobber Starter Pack** helps Thai fresh graduates navigate their first job: calculate net salary and income tax, understand social security, plan their money, and communicate professionally at work.

Most new graduates in Thailand start their first job without knowing how income tax is calculated, why social security is deducted from their salary, or how to write a proper work email. This app puts those answers in one place.

> 🚧 **Status:** in active development — see [Roadmap](#-roadmap)

---

## 📸 Screenshots

<!-- เพิ่มรูปไว้ในโฟลเดอร์ docs/screenshots แล้วแก้ชื่อไฟล์ด้านล่าง -->
| Dashboard | Salary | Tax | AI Assistant |
|---|---|---|---|
| ![](docs/screenshots/dashboard.png) | ![](docs/screenshots/salary.png) | ![](docs/screenshots/tax.png) | ![](docs/screenshots/ai.png) |

---

## ✨ Features

The home screen groups every tool into 5 categories — **Job hunting · Salary & money · Tax · Employee rights · Workplace communication** — with a search bar, upcoming-deadline cards, and an "Ask AI" button.

| | Feature | Description |
|---|---|---|
| ✅ | **Post-graduation checklist** | 23 to-dos from graduation to your first tax return, filtered by your profile (job seeker / employee / freelancer, student loan, military service). Progress is saved and each item links to the right tool |
| ⏰ | **Deadline reminders** | Yearly deadlines (tax filing, 50 Tawi, year-end deductions, military selection, student loan) appear on the home screen when they are coming up |
| 👤 | **Profile** | Saved on device; personalises the checklist and pre-fills your salary |
| 💰 | **Net salary calculator** | Monthly take-home pay after social security and estimated income tax |
| 🧾 | **Income tax planner** | Thai progressive tax brackets, employment expense deduction, personal allowance and other deductions |
| 🧮 | **Tax deduction planner** | Enter insurance, PVD, RMF, Thai ESG, parents' support etc. to see how much tax you save, which items hit their caps, and how much room is left |
| 🏥 | **Social security** | Employee & employer contributions using the 2026–2028 wage ceiling (17,500 THB), with the future ceilings built in |
| 📊 | **Financial planning** | Split your salary into essentials, savings, investment and lifestyle |
| 📈 | **Investment basics** | Getting started with investing as a first jobber |
| 💳 | **Credit & debt** | Understanding debt and credit |
| 🤝 | **Salary negotiation** | How to prepare and negotiate your first salary |
| 📄 | **Payslip reader** | Understand every line on your payslip |
| ✉️ | **Work email templates** | 12 ready-to-use emails in Thai & English (sick leave, follow-up, resignation, job application…) — fill in the blanks and copy |
| ⚖️ | **Labor law guide** | Pick a situation (laid off, unpaid salary, forced OT, pressured to resign…) to see the relevant sections of the Labor Protection Act and what to do next; basic rights; severance pay calculator |
| 🎤 | **Interview question bank** | Common questions for 9 career fields (TH/EN) with answer tips and a "practice with AI" button |
| 📝 | **Resume builder** | English resume form saved on device, 2 templates (Classic / Modern), export & share as PDF |
| ⏰ | **OT calculator** | Overtime and holiday pay at the legal rates (1.5× / 1× / 3×) |
| ⚖️ | **Job offer comparison** | Compare 2–3 offers by real monthly value: net pay incl. bonus, employer PVD, minus commute |
| 🏙️ | **Cost of living** | Can your salary cover rent, food and transport in Bangkok? Savings rate & rent warnings |
| 🧑‍💻 | **Freelance tax** | 3% withholding vs. actual tax — see if you pay more or get a refund |
| 🇬🇧 | **English at work** | Useful phrases for emails and the workplace |
| 🤖 | **Jobber AI** | OpenAI-powered chat that streams answers word by word, knows your profile (status, salary), and offers topic-based suggestions from each page; falls back to a rule-based demo when no API key is set |

Calculators are connected (salary → tax → deductions), remember your last inputs, and every tax, social-security and labor-law page shows the data year and a link to the official source.

---

## 🛠 Tech Stack

- **Mobile app:** Flutter (Material 3), Dart
- **Backend:** Node.js, Express, OpenAI API
- **Storage:** shared_preferences (on-device)
- **PDF:** pdf, printing
- **Font:** [IBM Plex Sans Thai](https://fonts.google.com/specimen/IBM+Plex+Sans+Thai) (SIL Open Font License)
- **Theme:** Material 3 with light / dark mode
- **Platforms:** Android, iOS, Web, macOS, Windows, Linux

```
lib/
├── app.dart                 # routes & theme
├── features/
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
│   ├── ai/                  # chat UI
│   └── dashboard/
backend/
└── server.js                # Jobber AI API (/api/chat)
```

Each feature keeps its calculation logic in `domain/` separate from the UI in `presentation/`.
All yearly tax and social-security figures live in one file: `lib/core/config/thai_rates.dart`.
Jobber AI answers from the same verified data (`backend/knowledge.md`), and a test fails if the two files drift apart.

### 🧪 Tests

- **Unit tests** for every calculator (tax, deductions, social security, severance, OT, freelance tax, offers)
- **Widget tests** for key flows: salary calculation, checklist progress saved to device, and layouts at 1×, 1.5× and 2× text size
- **Sync test** that keeps the AI's reference data in line with the app's figures

---

## 🚀 Getting Started

**Requirements:** Flutter SDK, Node.js 18+

```bash
# 1. Run the app
flutter pub get
flutter run

# Run unit tests
flutter test

# 2. Run the AI backend (optional, for the AI Assistant page)
cd backend
npm install
node server.js        # runs on http://localhost:3000
```

To use the real AI, create `backend/.env` (never commit this file):

```env
OPENAI_API_KEY=sk-...
OPENAI_MODEL=gpt-4o-mini   # optional
```

Without a key the backend answers in demo mode.

### ☁️ Deploy the backend (Render)

The repo includes a `render.yaml` blueprint.

1. Sign in to [Render](https://render.com) with GitHub → **New → Blueprint** → choose this repo
2. Enter `OPENAI_API_KEY` when asked, then deploy
3. Build the app with your backend URL:

```bash
flutter run --dart-define=API_URL=https://<your-service>.onrender.com/api/chat
```

The backend limits each IP to 30 requests per 10 minutes (`RATE_LIMIT_MAX`) to protect your OpenAI bill.
On Render's free plan the service sleeps when idle, so the first request may take ~30–60 seconds.

The app picks the backend URL automatically (`10.0.2.2` on the Android emulator, `127.0.0.1` elsewhere).
On a physical phone, pass your computer's IP:

```bash
flutter run --dart-define=API_URL=http://<your-computer-ip>:3000/api/chat
```

---

## 🗺 Roadmap

- [ ] 📲 Push notifications for deadlines (in-app reminders are done)

---

## ⚠️ Disclaimer

All calculations are estimates for learning purposes. Actual tax and social security amounts depend on individual circumstances — always check with the [Revenue Department](https://www.rd.go.th) and the [Social Security Office](https://www.sso.go.th).

---

Made with ❤️ for every Thai first jobber.
