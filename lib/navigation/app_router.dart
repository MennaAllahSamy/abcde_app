import 'package:go_router/go_router.dart';
import '../screens/onboarding/onboarding_screen.dart';
import '../screens/auth/login_screen.dart';
import '../screens/main/main_screen.dart';
import '../screens/care_journey/care_journey_screen.dart';
import '../screens/treatment/treatment_plan_screen.dart';
import '../screens/reports/reports_screen.dart';
import '../screens/feedback/feedback_screen.dart';
import '../screens/profile/profile_screen.dart';
import '../screens/alerts/alerts_screen.dart';
import '../screens/diagnosis/diagnosis_screen.dart';
import '../screens/development/development_screen.dart';
import '../screens/visits/appointment_screen.dart';

class AppRouter {
  static final router = GoRouter(
    initialLocation: '/onboarding',
    routes: [
      GoRoute(
        path: '/onboarding',
        builder: (ctx, _) => const OnboardingScreen(),
      ),
      GoRoute(
        path: '/login',
        builder: (ctx, _) => const LoginScreen(),
      ),
      GoRoute(
        path: '/main',
        builder: (ctx, state) {
          final tab = int.tryParse(state.uri.queryParameters['tab'] ?? '0') ?? 0;
          return MainScreen(initialTab: tab);
        },
        routes: [
          GoRoute(path: 'care-journey', builder: (ctx, _) => const CareJourneyScreen()),
          GoRoute(path: 'treatment', builder: (ctx, _) => const TreatmentPlanScreen()),
          GoRoute(path: 'reports', builder: (ctx, _) => const ReportsScreen()),
          GoRoute(path: 'feedback', builder: (ctx, _) => const FeedbackScreen()),
          GoRoute(path: 'profile', builder: (ctx, _) => const ProfileScreen()),
          GoRoute(path: 'alerts', builder: (ctx, _) => const AlertsScreen()),
          GoRoute(path: 'diagnosis', builder: (ctx, _) => const DiagnosisScreen()),
          GoRoute(path: 'development', builder: (ctx, _) => const DevelopmentScreen()),
          GoRoute(path: 'appointment', builder: (ctx, _) => const AppointmentScreen()),
        ],
      ),
    ],
  );
}
