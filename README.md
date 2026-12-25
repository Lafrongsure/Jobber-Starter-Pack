# Jobber Starter Pack

[![CI](https://github.com/Lafrongsure/Jobber-Starter-Pack/actions/workflows/ci.yml/badge.svg)](https://github.com/Lafrongsure/Jobber-Starter-Pack/actions/workflows/ci.yml)

**Live demo:** https://lafrongsure.github.io/Jobber-Starter-Pack/

> แอปผู้ช่วยเด็กจบใหม่ รู้เรื่องเงินเดือน ภาษี ประกันสังคม และสิทธิการทำงาน ตั้งแต่วันแรกที่เริ่มงาน

**Jobber Starter Pack** is a bilingual (Thai / English) Flutter web app for Thai new graduates. It works out take-home pay and income tax, explains social security and labor rights, builds a resume, and keeps a checklist of what to do after graduating.

Most new graduates in Thailand start their first job without knowing how income tax is calculated, why social security is deducted, or what they are owed if they are laid off. This app puts those answers in one place. Everything is stored on the user's device; there is no backend. The web version counts page views with [GoatCounter](https://www.goatcounter.com), which uses no cookies and sends only the page name, never anything the user types.

## Screenshots

| Home | Checklist | Resume builder | Net salary |
|---|---|---|---|
| <img src="docs/screenshots/home.png" width="200"> | <img src="docs/screenshots/checklist.png" width="200"> | <img src="docs/screenshots/resume.png" width="200"> | <img src="docs/screenshots/salary.png" width="200"> |

## Features

**Money and tax**
- Net salary after social security and estimated income tax
- Income tax with Thai progressive brackets, and a deduction planner (insurance, PVD, RMF, Thai ESG) that shows how much tax each item saves and when it hits its cap
- Social security contributions using the 2026–2028 wage ceiling, plus what you can claim (dental, health checks, unemployment)
- OT and holiday pay, freelance tax (3% withholding vs. actual tax), unemployment benefit, cost of living in Bangkok, and a side-by-side job offer comparison

**Guides**
- Filing tax online step by step, probation rights, resigning and changing jobs, first-time renting, avoiding job and phone scams
- Labor law by situation (laid off, unpaid salary, forced OT) with the relevant sections and next steps, and a severance calculator
- Student loan (กยศ.) guide, workplace glossary, and links to official services

**Job hunting**
- Resume builder with 3 layouts, 5 colors and an optional photo, sample resumes for 4 fields, exported as PDF
- Interview questions for 9 career fields, work email templates in Thai and English, salary negotiation tips

**Built from user feedback**
- A post-graduation checklist that adapts to your situation, with deadline reminders you can add to Google Calendar
- Plain-language help (ⓘ) on every jargon field, such as PVD or RMF
- Soft warnings for unusual inputs (e.g. 10 working hours a day, a yearly amount typed into a monthly field) that explain why without blocking the calculation
- Copy any result as text to send in a chat
- Pick any theme color on a color wheel, with light and dark mode
- Thai / English toggle, installable as a PWA, QR sharing, and backup / restore between devices

All yearly tax and social security figures live in one file (`lib/core/config/thai_rates.dart`), and every tax, social security and labor page shows the data year and links to its official source.

## Tech stack

- Flutter (Material 3) and Dart, deployed to GitHub Pages
- shared_preferences for on-device storage; pdf and printing for resume export
- GitHub Actions runs `flutter analyze` and the test suite, then deploys, on every push
- Fonts: [IBM Plex Sans Thai Looped](https://fonts.google.com/specimen/IBM+Plex+Sans+Thai+Looped) and [Mitr](https://fonts.google.com/specimen/Mitr) (SIL Open Font License)

```
lib/
├── app.dart          # routes and theme
├── core/             # config (ThaiRates, data sources), storage, i18n, theme
├── shared/           # widgets and helpers used across features
└── features/         # one folder per feature, each split into
                      # domain/ (calculations) and presentation/ (UI)
```

## Tests

110+ automated tests:
- Unit tests for every calculator (tax, deductions, social security, severance, OT, freelance tax, offers) and for the input warnings
- Widget tests for key flows, such as calculating salary, saving checklist progress, switching language and copying results
- A layout test that opens all 35 pages on a 360 px phone with text at 2× size and fails if anything overflows

## Getting started

Requires the Flutter SDK.

```bash
flutter pub get
flutter run -d chrome
flutter test
```

## Disclaimer

All calculations are estimates for learning purposes. Actual tax and social security depend on individual circumstances; check with the [Revenue Department](https://www.rd.go.th) and the [Social Security Office](https://www.sso.go.th).
