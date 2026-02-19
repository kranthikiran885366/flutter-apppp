import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'config/app_theme.dart';
import 'features/auth/screens/splash_screen_v2.dart';
import 'features/auth/screens/onboarding_screen.dart';
import 'features/auth/screens/login_screen_v2.dart';
import 'features/auth/screens/signup_screen.dart';
import 'features/auth/screens/otp_screen.dart';
import 'features/auth/screens/forgot_password_screen.dart';
import 'features/auth/screens/role_selection_screen.dart';
import 'features/home/screens/home_screen_complete.dart';
import 'features/events/screens/event_detail_screen_v2.dart';
import 'features/events/screens/event_listing_screen.dart';
import 'features/events/screens/event_grid_screen.dart';
import 'features/events/screens/event_filter_screen.dart';
import 'features/booking/screens/seat_selection_screen.dart';
import 'features/booking/screens/ticket_summary_screen.dart';
import 'features/booking/screens/payment_screen.dart';
import 'features/booking/screens/confirmation_screen_v2.dart';
import 'features/tickets/screens/my_tickets_screen.dart';
import 'features/profile/screens/profile_screen_v2.dart';
import 'features/organizer/screens/organizer_dashboard_screen.dart';
import 'features/organizer/screens/create_event_screen.dart';
import 'features/admin/screens/admin_panel_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const EventHubApp());
}

final GoRouter _router = GoRouter(
  initialLocation: '/splash',
  routes: [
    // Auth Routes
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
      path: '/otp',
      builder: (context, state) => const OTPScreen(),
    ),
    GoRoute(
      path: '/forgot-password',
      builder: (context, state) => const ForgotPasswordScreen(),
    ),
    GoRoute(
      path: '/role-selection',
      builder: (context, state) => const RoleSelectionScreen(),
    ),
    // User Routes
    GoRoute(
      path: '/home',
      builder: (context, state) => const HomeScreenComplete(),
    ),
    GoRoute(
      path: '/event-detail/:id',
      builder: (context, state) {
        final id = state.pathParameters['id'] ?? '1';
        return EventDetailScreenV2(eventId: id);
      },
    ),
    GoRoute(
      path: '/events-list',
      builder: (context, state) => const EventListingScreen(),
    ),
    GoRoute(
      path: '/events-grid',
      builder: (context, state) => const EventGridScreen(),
    ),
    GoRoute(
      path: '/filter-events',
      builder: (context, state) => const EventFilterScreen(),
    ),
    GoRoute(
      path: '/seat-selection/:eventId',
      builder: (context, state) {
        final eventId = state.pathParameters['eventId'] ?? '1';
        return SeatSelectionScreen(eventId: eventId);
      },
    ),
    GoRoute(
      path: '/ticket-summary/:eventId',
      builder: (context, state) {
        final eventId = state.pathParameters['eventId'] ?? '1';
        return TicketSummaryScreen(eventId: eventId);
      },
    ),
    GoRoute(
      path: '/payment/:eventId',
      builder: (context, state) {
        final eventId = state.pathParameters['eventId'] ?? '1';
        return PaymentScreen(eventId: eventId);
      },
    ),
    GoRoute(
      path: '/confirmation/:bookingId',
      builder: (context, state) {
        final bookingId = state.pathParameters['bookingId'] ?? '1';
        return ConfirmationScreenV2(bookingId: bookingId);
      },
    ),
    GoRoute(
      path: '/my-tickets',
      builder: (context, state) => const MyTicketsScreen(),
    ),
    GoRoute(
      path: '/profile',
      builder: (context, state) => const ProfileScreenV2(),
    ),
    // Organizer Routes
    GoRoute(
      path: '/organizer-dashboard',
      builder: (context, state) => const OrganizerDashboardScreen(),
    ),
    GoRoute(
      path: '/create-event',
      builder: (context, state) => const CreateEventScreen(),
    ),
    // Admin Routes
    GoRoute(
      path: '/admin-panel',
      builder: (context, state) => const AdminPanelScreen(),
    ),
  ],
);

class EventHubApp extends StatelessWidget {
  const EventHubApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'EventHub - Your Event Management App',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme(context),
      routerConfig: _router,
    );
  }
}
