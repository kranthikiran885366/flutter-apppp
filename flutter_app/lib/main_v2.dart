import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'config/app_theme.dart';
import 'features/auth/screens/splash_screen_v2.dart';
import 'features/auth/screens/onboarding_screen.dart';
import 'features/auth/screens/login_screen_v2.dart';
import 'features/auth/screens/signup_screen.dart';
import 'features/auth/screens/role_selection_screen.dart';
import 'features/auth/screens/otp_screen.dart';
import 'features/auth/screens/forgot_password_screen.dart';
import 'features/home/screens/home_screen_v2.dart';
import 'features/events/screens/event_detail_screen_v2.dart';
import 'features/booking/screens/seat_selection_screen.dart';
import 'features/booking/screens/ticket_summary_screen.dart';
import 'features/booking/screens/payment_screen.dart';
import 'features/booking/screens/confirmation_screen_v2.dart';
import 'features/tickets/screens/my_tickets_screen.dart';
import 'features/profile/screens/profile_screen_v2.dart';

void main() {
  runApp(const ProviderScope(child: EventHubApp()));
}

class EventHubApp extends StatelessWidget {
  const EventHubApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'EventHub - Event Management',
      theme: AppTheme.darkTheme,
      routerConfig: _router,
      debugShowCheckedModeBanner: false,
    );
  }
}

final _router = GoRouter(
  initialLocation: '/splash',
  routes: [
    // Auth routes
    GoRoute(
      path: '/splash',
      builder: (context, state) => const SplashScreenV2(),
    ),
    GoRoute(
      path: '/onboarding',
      builder: (context, state) => const OnboardingScreen(),
    ),
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginScreenV2(),
    ),
    GoRoute(
      path: '/signup',
      builder: (context, state) => const SignupScreen(),
    ),
    GoRoute(
      path: '/role-selection',
      builder: (context, state) => const RoleSelectionScreen(),
    ),
    GoRoute(
      path: '/otp',
      builder: (context, state) => const OTPScreen(),
    ),
    GoRoute(
      path: '/forgot-password',
      builder: (context, state) => const ForgotPasswordScreen(),
    ),

    // Main app routes
    GoRoute(
      path: '/home',
      builder: (context, state) => const HomeScreenV2(),
    ),
    GoRoute(
      path: '/search',
      builder: (context, state) => const HomeScreenV2(),
    ),
    GoRoute(
      path: '/event-detail',
      builder: (context, state) => const EventDetailScreenV2(),
    ),

    // Booking flow routes
    GoRoute(
      path: '/seat-selection',
      builder: (context, state) => const SeatSelectionScreen(),
    ),
    GoRoute(
      path: '/ticket-summary',
      builder: (context, state) => const TicketSummaryScreen(),
    ),
    GoRoute(
      path: '/payment',
      builder: (context, state) => const PaymentScreen(),
    ),
    GoRoute(
      path: '/confirmation',
      builder: (context, state) => const ConfirmationScreenV2(),
    ),

    // User routes
    GoRoute(
      path: '/my-tickets',
      builder: (context, state) => const MyTicketsScreen(),
    ),
    GoRoute(
      path: '/profile',
      builder: (context, state) => const ProfileScreenV2(),
    ),
  ],
);
