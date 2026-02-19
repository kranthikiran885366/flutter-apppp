import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'config/app_theme.dart';

// Auth Screens
import 'features/auth/screens/splash_screen_v2.dart';
import 'features/auth/screens/onboarding_screen.dart';
import 'features/auth/screens/login_screen_v2.dart';
import 'features/auth/screens/signup_screen.dart';
import 'features/auth/screens/otp_screen.dart';
import 'features/auth/screens/forgot_password_screen.dart';
import 'features/auth/screens/role_selection_screen.dart';

// Home Screens
import 'features/home/screens/home_screen_complete.dart';

// Event Screens
import 'features/events/screens/event_detail_screen_v2.dart';
import 'features/events/screens/event_listing_screen.dart';
import 'features/events/screens/event_grid_screen.dart';
import 'features/events/screens/event_filter_screen.dart';

// Booking Screens
import 'features/booking/screens/seat_selection_screen.dart';
import 'features/booking/screens/ticket_summary_screen.dart';
import 'features/booking/screens/payment_screen.dart';
import 'features/booking/screens/confirmation_screen_v2.dart';

// Ticket & Profile Screens
import 'features/tickets/screens/my_tickets_screen.dart';
import 'features/profile/screens/profile_screen_v2.dart';

// Organizer Screens
import 'features/organizer/screens/organizer_dashboard_screen.dart';
import 'features/organizer/screens/create_event_screen.dart';

// Admin Screens
import 'features/admin/screens/admin_panel_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const EventHubApp());
}

final GoRouter _router = GoRouter(
  initialLocation: '/splash',
  errorBuilder: (context, state) => Scaffold(
    body: Center(
      child: Text('Error: ${state.error}'),
    ),
  ),
  routes: [
    // ============== AUTH ROUTES ==============
    GoRoute(
      path: '/splash',
      name: 'splash',
      builder: (context, state) => const SplashScreenV2(),
    ),
    GoRoute(
      path: '/onboarding',
      name: 'onboarding',
      builder: (context, state) => const OnboardingScreen(),
    ),
    GoRoute(
      path: '/login',
      name: 'login',
      builder: (context, state) => const LoginScreenV2(),
    ),
    GoRoute(
      path: '/signup',
      name: 'signup',
      builder: (context, state) => const SignupScreen(),
    ),
    GoRoute(
      path: '/otp',
      name: 'otp',
      builder: (context, state) => const OTPScreen(),
    ),
    GoRoute(
      path: '/forgot-password',
      name: 'forgot_password',
      builder: (context, state) => const ForgotPasswordScreen(),
    ),
    GoRoute(
      path: '/role-selection',
      name: 'role_selection',
      builder: (context, state) => const RoleSelectionScreen(),
    ),

    // ============== HOME ROUTE ==============
    GoRoute(
      path: '/home',
      name: 'home',
      builder: (context, state) => const HomeScreenComplete(),
    ),

    // ============== EVENT ROUTES ==============
    GoRoute(
      path: '/event-detail/:id',
      name: 'event_detail',
      builder: (context, state) {
        final id = state.pathParameters['id'] ?? '1';
        return EventDetailScreenV2(eventId: id);
      },
    ),
    GoRoute(
      path: '/events-list',
      name: 'events_list',
      builder: (context, state) => const EventListingScreen(),
    ),
    GoRoute(
      path: '/events-grid',
      name: 'events_grid',
      builder: (context, state) => const EventGridScreen(),
    ),
    GoRoute(
      path: '/filter-events',
      name: 'filter_events',
      builder: (context, state) => const EventFilterScreen(),
    ),

    // ============== BOOKING ROUTES ==============
    GoRoute(
      path: '/seat-selection/:eventId',
      name: 'seat_selection',
      builder: (context, state) {
        final eventId = state.pathParameters['eventId'] ?? '1';
        return SeatSelectionScreen(eventId: eventId);
      },
    ),
    GoRoute(
      path: '/ticket-summary/:eventId',
      name: 'ticket_summary',
      builder: (context, state) {
        final eventId = state.pathParameters['eventId'] ?? '1';
        return TicketSummaryScreen(eventId: eventId);
      },
    ),
    GoRoute(
      path: '/payment/:eventId',
      name: 'payment',
      builder: (context, state) {
        final eventId = state.pathParameters['eventId'] ?? '1';
        return PaymentScreen(eventId: eventId);
      },
    ),
    GoRoute(
      path: '/confirmation/:bookingId',
      name: 'confirmation',
      builder: (context, state) {
        final bookingId = state.pathParameters['bookingId'] ?? '1';
        return ConfirmationScreenV2(bookingId: bookingId);
      },
    ),

    // ============== USER ROUTES ==============
    GoRoute(
      path: '/my-tickets',
      name: 'my_tickets',
      builder: (context, state) => const MyTicketsScreen(),
    ),
    GoRoute(
      path: '/profile',
      name: 'profile',
      builder: (context, state) => const ProfileScreenV2(),
    ),

    // ============== ORGANIZER ROUTES ==============
    GoRoute(
      path: '/organizer-dashboard',
      name: 'organizer_dashboard',
      builder: (context, state) => const OrganizerDashboardScreen(),
    ),
    GoRoute(
      path: '/create-event',
      name: 'create_event',
      builder: (context, state) => const CreateEventScreen(),
    ),

    // ============== ADMIN ROUTES ==============
    GoRoute(
      path: '/admin-panel',
      name: 'admin_panel',
      builder: (context, state) => const AdminPanelScreen(),
    ),
  ],
);

class EventHubApp extends StatelessWidget {
  const EventHubApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'EventHub - Event Management App',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme(context),
      routerConfig: _router,
    );
  }
}
