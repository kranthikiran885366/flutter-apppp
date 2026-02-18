/// App-wide constants and configuration
class AppConstants {
  // API
  static const String baseUrl = 'https://api.eventhub.com';
  static const String firebaseProjectId = 'event-hub-prod';

  // Timeouts
  static const Duration apiTimeout = Duration(seconds: 30);
  static const Duration animationDuration = Duration(milliseconds: 300);
  static const Duration shortAnimationDuration = Duration(milliseconds: 150);

  // Pagination
  static const int pageSize = 20;
  static const int initialEvents = 10;

  // Validation
  static const int minPasswordLength = 8;
  static const int maxEventTitle = 100;
  static const int maxEventDescription = 5000;

  // URLs
  static const String privacyPolicyUrl = 'https://eventhub.com/privacy';
  static const String termsOfServiceUrl = 'https://eventhub.com/terms';
  static const String contactUrl = 'https://eventhub.com/contact';

  // Email
  static const String supportEmail = 'support@eventhub.com';

  // Social Links
  static const String twitterUrl = 'https://twitter.com/eventhub';
  static const String instagramUrl = 'https://instagram.com/eventhub';
  static const String facebookUrl = 'https://facebook.com/eventhub';

  // App Store Links
  static const String appStoreUrl = 'https://apps.apple.com/app/event-hub';
  static const String playStoreUrl = 'https://play.google.com/store/apps/details?id=com.eventhub.app';

  // Payment
  static const String stripePublishableKey = 'pk_live_your_key_here';
  static const String razorpayKeyId = 'your_razorpay_key_id';

  // Cache Duration
  static const Duration cacheDuration = Duration(hours: 24);
  static const Duration eventsCacheDuration = Duration(hours: 6);

  // Hive Boxes
  static const String userBoxName = 'users';
  static const String eventsBoxName = 'events';
  static const String bookingsBoxName = 'bookings';
  static const String preferencesBoxName = 'preferences';
}

/// User roles in the application
enum UserRole {
  user('user'),
  organizer('organizer'),
  admin('admin');

  final String value;
  const UserRole(this.value);
}

/// Event categories
enum EventCategory {
  music('Music'),
  sports('Sports'),
  technology('Technology'),
  food('Food & Beverage'),
  art('Art & Culture'),
  business('Business'),
  educational('Educational'),
  entertainment('Entertainment'),
  other('Other');

  final String displayName;
  const EventCategory(this.displayName);
}

/// Event status
enum EventStatus {
  upcoming('Upcoming'),
  ongoing('Ongoing'),
  completed('Completed'),
  cancelled('Cancelled');

  final String displayName;
  const EventStatus(this.displayName);
}

/// Ticket status
enum TicketStatus {
  available('Available'),
  sold('Sold'),
  reserved('Reserved');

  final String displayName;
  const TicketStatus(this.displayName);
}

/// Booking status
enum BookingStatus {
  pending('Pending'),
  confirmed('Confirmed'),
  cancelled('Cancelled'),
  completed('Completed');

  final String displayName;
  const BookingStatus(this.displayName);
}

/// Sort options for events
enum EventSortOption {
  newest('Newest First'),
  mostPopular('Most Popular'),
  closest('Closest Date'),
  lowestPrice('Lowest Price'),
  highestRated('Highest Rated');

  final String displayName;
  const EventSortOption(this.displayName);
}
