# 💼 Jobber Starter Pack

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

| | Feature | Description |
|---|---|---|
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
| 🇬🇧 | **English at work** | Useful phrases for emails and the workplace |
| 🤖 | **Jobber AI (demo)** | Chat assistant for common first-job questions (currently rule-based) |

Calculators are connected: the salary result can be sent straight to the tax planner and the financial planner.

---

## 🛠 Tech Stack

- **Mobile app:** Flutter (Material 3), Dart
- **Backend:** Node.js, Express
- **Platforms:** Android, iOS, Web, macOS, Windows, Linux

```
lib/
├── app.dart                 # routes & theme
├── features/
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

The app picks the backend URL automatically (`10.0.2.2` on the Android emulator, `127.0.0.1` elsewhere).
On a physical phone, pass your computer's IP:

```bash
flutter run --dart-define=API_URL=http://<your-computer-ip>:3000/api/chat
```

---

## 🗺 Roadmap

- [ ] ✅ Post-graduation checklist with deadline reminders
- [ ] 👤 User profile with saved data
- [ ] 🤖 Connect Jobber AI to a real LLM

---

## ⚠️ Disclaimer

All calculations are estimates for learning purposes. Actual tax and social security amounts depend on individual circumstances — always check with the [Revenue Department](https://www.rd.go.th) and the [Social Security Office](https://www.sso.go.th).

---

Made with ❤️ for every Thai first jobber.
