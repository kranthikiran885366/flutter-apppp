import 'package:event_hub/config/app_constants.dart';

class UserModel {
  final String id;
  final String email;
  final String? displayName;
  final String? profileImage;
  final UserRole role;
  final bool emailVerified;
  final String? phoneNumber;
  final String? bio;
  final String? location;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final bool isActive;
  final List<String> favoriteEventIds;
  final double rating;
  final int totalBookings;

  UserModel({
    required this.id,
    required this.email,
    this.displayName,
    this.profileImage,
    this.role = UserRole.user,
    this.emailVerified = false,
    this.phoneNumber,
    this.bio,
    this.location,
    required this.createdAt,
    this.updatedAt,
    this.isActive = true,
    this.favoriteEventIds = const [],
    this.rating = 0.0,
    this.totalBookings = 0,
  });

  UserModel copyWith({
    String? id,
    String? email,
    String? displayName,
    String? profileImage,
    UserRole? role,
    bool? emailVerified,
    String? phoneNumber,
    String? bio,
    String? location,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isActive,
    List<String>? favoriteEventIds,
    double? rating,
    int? totalBookings,
  }) {
    return UserModel(
      id: id ?? this.id,
      email: email ?? this.email,
      displayName: displayName ?? this.displayName,
      profileImage: profileImage ?? this.profileImage,
      role: role ?? this.role,
      emailVerified: emailVerified ?? this.emailVerified,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      bio: bio ?? this.bio,
      location: location ?? this.location,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isActive: isActive ?? this.isActive,
      favoriteEventIds: favoriteEventIds ?? this.favoriteEventIds,
      rating: rating ?? this.rating,
      totalBookings: totalBookings ?? this.totalBookings,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'email': email,
      'displayName': displayName,
      'profileImage': profileImage,
      'role': role.value,
      'emailVerified': emailVerified,
      'phoneNumber': phoneNumber,
      'bio': bio,
      'location': location,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
      'isActive': isActive,
      'favoriteEventIds': favoriteEventIds,
      'rating': rating,
      'totalBookings': totalBookings,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'] ?? '',
      email: map['email'] ?? '',
      displayName: map['displayName'],
      profileImage: map['profileImage'],
      role: _parseUserRole(map['role']),
      emailVerified: map['emailVerified'] ?? false,
      phoneNumber: map['phoneNumber'],
      bio: map['bio'],
      location: map['location'],
      createdAt: DateTime.parse(map['createdAt'] ?? DateTime.now().toIso8601String()),
      updatedAt: map['updatedAt'] != null ? DateTime.parse(map['updatedAt']) : null,
      isActive: map['isActive'] ?? true,
      favoriteEventIds: List<String>.from(map['favoriteEventIds'] ?? []),
      rating: (map['rating'] ?? 0.0).toDouble(),
      totalBookings: map['totalBookings'] ?? 0,
    );
  }

  static UserRole _parseUserRole(String? value) {
    switch (value) {
      case 'organizer':
        return UserRole.organizer;
      case 'admin':
        return UserRole.admin;
      default:
        return UserRole.user;
    }
  }

  @override
  String toString() => 'UserModel(id: $id, email: $email, displayName: $displayName, role: $role)';
}
