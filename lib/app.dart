import 'package:flutter/material.dart';

import 'core/storage/app_storage.dart';

import 'features/navigation/presentation/main_navigation.dart';
import 'features/tax/presentation/tax_page.dart';
import 'features/salary/presentation/salary_page.dart';
import 'features/social_security/presentation/social_security_page.dart';
import 'features/financial_planning/presentation/financial_planning_page.dart';
import 'features/investment/presentation/investment_page.dart';
import 'features/debt/presentation/debt_page.dart';
import 'features/salary/presentation/salary_negotiation_page.dart';
import 'features/salary/presentation/payslip_page.dart';
import 'features/english/presentation/english_page.dart';
import 'features/ai/presentation/ai_page.dart';
import 'features/email/presentation/email_templates_page.dart';
import 'features/labor/presentation/labor_law_page.dart';
import 'features/tax/presentation/tax_deduction_page.dart';
import 'features/profile/presentation/profile_page.dart';
import 'features/checklist/presentation/checklist_page.dart';
import 'features/interview/presentation/interview_page.dart';
import 'features/resume/presentation/resume_page.dart';
import 'features/tools/presentation/ot_page.dart';
import 'features/tools/presentation/offer_compare_page.dart';
import 'features/tools/presentation/living_cost_page.dart';
import 'features/tools/presentation/freelance_tax_page.dart';

class JobberStarterPackApp extends StatelessWidget {
  const JobberStarterPackApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: AppStorage.themeMode,
      builder: (context, themeMode, _) => _buildApp(themeMode),
    );
  }

  static ThemeData _buildTheme(Brightness brightness) {
    return ThemeData(
      useMaterial3: true,
      colorSchemeSeed: Colors.indigo,
      brightness: brightness,
      fontFamily: 'IBMPlexSansThai',
    );
  }

  Widget _buildApp(ThemeMode themeMode) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: 'Jobber Starter Pack',

      theme: _buildTheme(Brightness.light),
      darkTheme: _buildTheme(Brightness.dark),
      themeMode: themeMode,

      initialRoute: '/',

      routes: {
        '/': (context) =>
            const MainNavigation(),
        '/financial-planning': (context) =>
            const FinancialPlanningPage(),

        '/tax': (context) {
            final arguments =
               ModalRoute.of(context)
               ?.settings
               .arguments;

               if (arguments is Map<String, double>) {
                  return TaxPage(
                    annualIncome:
                    arguments['annualIncome'],
                    socialSecurity:
                    arguments['socialSecurity'],
                  );
                }

              return const TaxPage();
        },

        '/salary': (context) =>
            const SalaryPage(),
        '/salary-negotiation': (context) =>
            const SalaryNegotiationPage(),

        '/investment': (context) =>
            const InvestmentPage(),

        '/debt': (context) =>
            const DebtPage(),

        '/payslip': (context) =>
            const PayslipPage(),

        '/social-security': (context) =>
            const SocialSecurityPage(),

        '/english': (context) =>
            const EnglishPage(),

        '/ai': (context) => const AiPage(),

        '/email-templates': (context) =>
            const EmailTemplatesPage(),

        '/labor': (context) => const LaborLawPage(),

        '/profile': (context) => const ProfilePage(),

        '/checklist': (context) => const ChecklistPage(),

        '/interview': (context) => const InterviewPage(),

        '/resume': (context) => const ResumePage(),

        '/tools/ot': (context) => const OtPage(),
        '/tools/offers': (context) => const OfferComparePage(),
        '/tools/living': (context) => const LivingCostPage(),
        '/tools/freelance-tax': (context) => const FreelanceTaxPage(),

        '/tax-deduction': (context) {
          final arguments =
              ModalRoute.of(context)?.settings.arguments;

          return TaxDeductionPage(
            annualIncome: arguments is double ? arguments : null,
          );
        },
      },
    );
  }
}