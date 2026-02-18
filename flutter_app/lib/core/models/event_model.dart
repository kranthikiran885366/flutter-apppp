import 'package:event_hub/config/app_constants.dart';

class EventModel {
  final String id;
  final String title;
  final String description;
  final String organizerId;
  final String organizerName;
  final String? organizerImage;
  final String? bannerImage;
  final String? thumbnailImage;
  final EventCategory category;
  final EventStatus status;
  final DateTime startDateTime;
  final DateTime endDateTime;
  final String location;
  final double? latitude;
  final double? longitude;
  final int totalTickets;
  final int availableTickets;
  final double minPrice;
  final double maxPrice;
  final double rating;
  final int totalReviews;
  final int attendeeCount;
  final bool isFeatured;
  final bool isLive;
  final List<String> imageGallery;
  final List<String> tags;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final String? faqJson;
  final String? termsJson;

  EventModel({
    required this.id,
    required this.title,
    required this.description,
    required this.organizerId,
    required this.organizerName,
    this.organizerImage,
    this.bannerImage,
    this.thumbnailImage,
    this.category = EventCategory.other,
    this.status = EventStatus.upcoming,
    required this.startDateTime,
    required this.endDateTime,
    required this.location,
    this.latitude,
    this.longitude,
    this.totalTickets = 0,
    this.availableTickets = 0,
    this.minPrice = 0.0,
    this.maxPrice = 0.0,
    this.rating = 0.0,
    this.totalReviews = 0,
    this.attendeeCount = 0,
    this.isFeatured = false,
    this.isLive = false,
    this.imageGallery = const [],
    this.tags = const [],
    required this.createdAt,
    this.updatedAt,
    this.faqJson,
    this.termsJson,
  });

  bool get isSoldOut => availableTickets <= 0;
  bool get isUpcoming => status == EventStatus.upcoming;
  bool get isOngoing => status == EventStatus.ongoing;
  bool get isCompleted => status == EventStatus.completed;
  
  Duration get daysUntilEvent => startDateTime.difference(DateTime.now());
  bool get startsToday => DateTime.now().day == startDateTime.day && 
                          DateTime.now().month == startDateTime.month &&
                          DateTime.now().year == startDateTime.year;

  EventModel copyWith({
    String? id,
    String? title,
    String? description,
    String? organizerId,
    String? organizerName,
    String? organizerImage,
    String? bannerImage,
    String? thumbnailImage,
    EventCategory? category,
    EventStatus? status,
    DateTime? startDateTime,
    DateTime? endDateTime,
    String? location,
    double? latitude,
    double? longitude,
    int? totalTickets,
    int? availableTickets,
    double? minPrice,
    double? maxPrice,
    double? rating,
    int? totalReviews,
    int? attendeeCount,
    bool? isFeatured,
    bool? isLive,
    List<String>? imageGallery,
    List<String>? tags,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? faqJson,
    String? termsJson,
  }) {
    return EventModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      organizerId: organizerId ?? this.organizerId,
      organizerName: organizerName ?? this.organizerName,
      organizerImage: organizerImage ?? this.organizerImage,
      bannerImage: bannerImage ?? this.bannerImage,
      thumbnailImage: thumbnailImage ?? this.thumbnailImage,
      category: category ?? this.category,
      status: status ?? this.status,
      startDateTime: startDateTime ?? this.startDateTime,
      endDateTime: endDateTime ?? this.endDateTime,
      location: location ?? this.location,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      totalTickets: totalTickets ?? this.totalTickets,
      availableTickets: availableTickets ?? this.availableTickets,
      minPrice: minPrice ?? this.minPrice,
      maxPrice: maxPrice ?? this.maxPrice,
      rating: rating ?? this.rating,
      totalReviews: totalReviews ?? this.totalReviews,
      attendeeCount: attendeeCount ?? this.attendeeCount,
      isFeatured: isFeatured ?? this.isFeatured,
      isLive: isLive ?? this.isLive,
      imageGallery: imageGallery ?? this.imageGallery,
      tags: tags ?? this.tags,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      faqJson: faqJson ?? this.faqJson,
      termsJson: termsJson ?? this.termsJson,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'organizerId': organizerId,
      'organizerName': organizerName,
      'organizerImage': organizerImage,
      'bannerImage': bannerImage,
      'thumbnailImage': thumbnailImage,
      'category': category.name,
      'status': status.name,
      'startDateTime': startDateTime.toIso8601String(),
      'endDateTime': endDateTime.toIso8601String(),
      'location': location,
      'latitude': latitude,
      'longitude': longitude,
      'totalTickets': totalTickets,
      'availableTickets': availableTickets,
      'minPrice': minPrice,
      'maxPrice': maxPrice,
      'rating': rating,
      'totalReviews': totalReviews,
      'attendeeCount': attendeeCount,
      'isFeatured': isFeatured,
      'isLive': isLive,
      'imageGallery': imageGallery,
      'tags': tags,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
      'faqJson': faqJson,
      'termsJson': termsJson,
    };
  }

  factory EventModel.fromMap(Map<String, dynamic> map) {
    return EventModel(
      id: map['id'] ?? '',
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      organizerId: map['organizerId'] ?? '',
      organizerName: map['organizerName'] ?? '',
      organizerImage: map['organizerImage'],
      bannerImage: map['bannerImage'],
      thumbnailImage: map['thumbnailImage'],
      category: _parseEventCategory(map['category']),
      status: _parseEventStatus(map['status']),
      startDateTime: DateTime.parse(map['startDateTime'] ?? DateTime.now().toIso8601String()),
      endDateTime: DateTime.parse(map['endDateTime'] ?? DateTime.now().toIso8601String()),
      location: map['location'] ?? '',
      latitude: (map['latitude'] as num?)?.toDouble(),
      longitude: (map['longitude'] as num?)?.toDouble(),
      totalTickets: map['totalTickets'] ?? 0,
      availableTickets: map['availableTickets'] ?? 0,
      minPrice: (map['minPrice'] ?? 0.0).toDouble(),
      maxPrice: (map['maxPrice'] ?? 0.0).toDouble(),
      rating: (map['rating'] ?? 0.0).toDouble(),
      totalReviews: map['totalReviews'] ?? 0,
      attendeeCount: map['attendeeCount'] ?? 0,
      isFeatured: map['isFeatured'] ?? false,
      isLive: map['isLive'] ?? false,
      imageGallery: List<String>.from(map['imageGallery'] ?? []),
      tags: List<String>.from(map['tags'] ?? []),
      createdAt: DateTime.parse(map['createdAt'] ?? DateTime.now().toIso8601String()),
      updatedAt: map['updatedAt'] != null ? DateTime.parse(map['updatedAt']) : null,
      faqJson: map['faqJson'],
      termsJson: map['termsJson'],
    );
  }

  static EventCategory _parseEventCategory(String? value) {
    for (var category in EventCategory.values) {
      if (category.name == value) return category;
    }
    return EventCategory.other;
  }

  static EventStatus _parseEventStatus(String? value) {
    for (var status in EventStatus.values) {
      if (status.name == value) return status;
    }
    return EventStatus.upcoming;
  }

  @override
  String toString() => 'EventModel(id: $id, title: $title, category: $category)';
}
