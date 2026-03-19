import 'package:flutter/foundation.dart';

enum UserRole { attendee, organizer }

/// Converts string to UserRole enum
UserRole userRoleFromString(String role) {
  switch (role.toLowerCase()) {
    case 'organizer':
      return UserRole.organizer;
    case 'attendee':
    default:
      return UserRole.attendee;
  }
}

/// Converts UserRole enum to string
String userRoleToString(UserRole role) {
  return describeEnum(role);
}

class UserModel {
  int? id;
  String name;
  String email;
  String? phone;
  String? profileImageUrl;
  UserRole role;

  UserModel({
    this.id,
    required this.name,
    required this.email,
    this.phone,
    this.profileImageUrl,
    this.role = UserRole.attendee,
  });

  /// Convert JSON map to UserModel
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'],
      profileImageUrl: json['profile_image_url'],
      role: json['role'] != null
          ? userRoleFromString(json['role'])
          : UserRole.attendee,
    );
  }

  /// Convert UserModel to JSON map
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'profile_image_url': profileImageUrl,
      'role': userRoleToString(role),
    };
  }
}