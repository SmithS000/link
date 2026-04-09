import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

enum UserRole { attendee, organizer }

/// Converts string to UserRole enum
UserRole stringToUserRole(String role) {
  switch (role.toLowerCase()) {
    case 'organizer':
      return UserRole.organizer;
    case 'attendee':
      return UserRole.attendee;
    default:
      return UserRole.attendee;
  }
}

/// Converts UserRole enum to string
String userRoleToString(UserRole role) {
  switch (role) {
    case UserRole.organizer:
      return 'organizer';
    case UserRole.attendee:
      return 'attendee';
  }
}

class UserModel {
  int? id;
  String firstname;
  String lastname;
  String password;
  String email;
  String? phone;
  String? profileImageUrl;
  UserRole role;
  String? bio;

  UserModel({
    this.id,
    required this.firstname,
    required this.lastname,
    required this.password,
    required this.email,
    this.phone,
    this.profileImageUrl,
    this.role = UserRole.attendee,
    this.bio
  });

  factory UserModel.fromJSON(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] is int ? json['id'] : int.tryParse(json['id'].toString()),

      firstname: json['firstname'] ?? json['first_name'] ?? '',
      lastname: json['lastname'] ?? json['last_name'] ?? '',
      password: json['password_hash'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'],
      profileImageUrl: json['profile_image_url'],
      role: json['role'] != null
          ? stringToUserRole(json['role'])
          : UserRole.attendee,
      bio: json["bio"] ?? "",
    );
  }

  Map<String, dynamic> toJSON() {
    return {
      'id': id,
      'firstname': firstname,
      'lastname': lastname,
      'email': email,
      'phone': phone,
      'profile_image_url': profileImageUrl,
      'role': userRoleToString(role),
      'bio': bio
    };
  }
}
