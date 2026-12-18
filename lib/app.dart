import 'package:flutter/material.dart';

import 'core/i18n/app_language.dart';
import 'core/storage/app_storage.dart';
import 'core/theme/app_palette.dart';
import 'shared/widgets/feedback.dart';

import 'features/navigation/presentation/main_navigation.dart';
import 'features/onboarding/presentation/onboarding_page.dart';
import 'features/tax/presentation/tax_page.dart';
import 'features/salary/presentation/salary_page.dart';
import 'features/social_security/presentation/social_security_page.dart';
import 'features/financial_planning/presentation/financial_planning_page.dart';
import 'features/investment/presentation/investment_page.dart';
import 'features/debt/presentation/debt_page.dart';
import 'features/salary/presentation/salary_negotiation_page.dart';
import 'features/salary/presentation/payslip_page.dart';
import 'features/english/presentation/english_page.dart';
import 'features/email/presentation/email_templates_page.dart';
import 'features/labor/domain/labor_law_data.dart';
import 'features/labor/presentation/labor_law_page.dart';
import 'features/labor/presentation/labor_situation_page.dart';
import 'features/tax/presentation/tax_deduction_page.dart';
import 'features/profile/presentation/profile_page.dart';
import 'features/checklist/presentation/checklist_page.dart';
import 'features/checklist/presentation/calendar_page.dart';
import 'features/interview/presentation/interview_page.dart';
import 'features/resume/presentation/resume_page.dart';
import 'features/tools/presentation/ot_page.dart';
import 'features/tools/presentation/offer_compare_page.dart';
import 'features/tools/presentation/living_cost_page.dart';
import 'features/tools/presentation/freelance_tax_page.dart';
import 'features/tools/presentation/unemployment_page.dart';
import 'features/guide/presentation/glossary_page.dart';
import 'features/guide/presentation/links_page.dart';
import 'features/guide/presentation/student_loan_page.dart';
import 'features/guide/presentation/renting_page.dart';
import 'features/guide/presentation/guide_article_page.dart';
import 'features/guide/domain/guide_articles.dart';
import 'features/more/presentation/backup_page.dart';
import 'features/more/presentation/install_guide_page.dart';
import 'features/more/presentation/share_app_page.dart';

class JobberStarterPackApp extends StatelessWidget {
  const JobberStarterPackApp({super.key});

  static final _navigatorKey = GlobalKey<NavigatorState>();
  static final _routeObserver = FeedbackRouteObserver();

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([
        AppStorage.themeMode,
        AppStorage.palette,
        AppStorage.customColor,
      ]),
      builder: (context, _) => _buildApp(AppStorage.themeMode.value),
    );
  }

  static ThemeData _theme(Brightness brightness) {
    final custom = AppStorage.customColor.value;
    if (custom == null) return buildAppTheme(AppStorage.palette.value, brightness);

    final seed = Color(custom);
    return buildAppThemeFromSeed(seed, backgroundFor(seed), brightness);
  }

  Widget _buildApp(ThemeMode themeMode) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: 'Jobber Starter Pack',

      theme: _theme(Brightness.light),
      darkTheme: _theme(Brightness.dark),
      themeMode: themeMode,

      // จอกว้าง (คอม/แท็บเล็ต): จำกัดความกว้างเนื้อหาไว้ตรงกลาง อ่านง่ายขึ้น
      navigatorKey: _navigatorKey,
      navigatorObservers: [_routeObserver],

      builder: (context, child) => LanguageScope(
        notifier: AppStorage.language,
        child: _CenteredLayout(
          child: Stack(
            fit: StackFit.expand,
            children: [
              child!,
              FeedbackEdgeTab(navigatorKey: _navigatorKey),
            ],
          ),
        ),
      ),

      initialRoute: '/',

      // เปิดแอปที่หน้าแรกเสมอ แม้ลิงก์ที่ได้รับจะเป็นหน้าย่อย (เช่น /#/links)
      // เพื่อนที่ได้ลิงก์จะเริ่มจากหน้าหลักทุกครั้ง
      onGenerateInitialRoutes: (_) => [
        MaterialPageRoute<void>(
          settings: const RouteSettings(name: '/'),
          builder: (context) => const MainNavigation(),
        ),
      ],

      // ลิงก์ตรงไปเรื่องเดียวในหน้ากฎหมายแรงงาน (จากผลค้นหา) เช่น /labor/situation/3
      onGenerateRoute: (settings) {
        final name = settings.name ?? '';
        const prefix = '/labor/situation/';
        if (!name.startsWith(prefix)) return null;
        final index = int.tryParse(name.substring(prefix.length));
        if (index == null || index < 0 || index >= laborSituations.length) return null;
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (context) => LaborSituationPage(situation: laborSituations[index]),
        );
      },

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
        '/tools/unemployment': (context) => const UnemploymentPage(),

        '/student-loan': (context) => const StudentLoanPage(),
        '/glossary': (context) => const GlossaryPage(),
        '/links': (context) => const LinksPage(),
        '/renting': (context) => const RentingPage(),
        '/tax-filing': (context) =>
            const GuideArticlePage(article: taxFilingGuide),
        '/sso-benefits': (context) =>
            const GuideArticlePage(article: socialSecurityBenefitsGuide),
        '/probation': (context) =>
            const GuideArticlePage(article: probationGuide),
        '/resigning': (context) =>
            const GuideArticlePage(article: resigningGuide),
        '/scams': (context) =>
            const GuideArticlePage(article: scamGuide),
        '/government-jobs': (context) =>
            const GuideArticlePage(article: governmentJobsGuide),
        '/email-etiquette': (context) =>
            const GuideArticlePage(article: emailEtiquetteGuide),

        '/calendar': (context) => const CalendarPage(),
        '/welcome': (context) => const OnboardingPage(),
        '/install': (context) => const InstallGuidePage(),
        '/share': (context) => const ShareAppPage(),
        '/backup': (context) => const BackupPage(),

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

/// จำกัดความกว้างของแอปบนจอกว้าง ให้อยู่ตรงกลางเหมือนเว็บทั่วไป
/// บนมือถือ (จอแคบกว่า maxWidth) หน้าตาเหมือนเดิมทุกอย่าง
class _CenteredLayout extends StatelessWidget {
  static const double maxWidth = 720;

  final Widget child;

  const _CenteredLayout({required this.child});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return ColoredBox(
      color: colors.surfaceContainerHighest,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: maxWidth),
          child: Material(
            elevation: 1,
            child: child,
          ),
        ),
      ),
    );
  }
}
