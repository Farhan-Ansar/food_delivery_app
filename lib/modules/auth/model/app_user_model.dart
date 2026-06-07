import 'package:firebase_auth/firebase_auth.dart';

class AppUserModel {
  final String uid;
  final String name;
  final String email;
  final String photoUrl;
  final String phone;
  final String role;
  final String status;
  final String provider;

  AppUserModel({
    required this.uid,
    required this.name,
    required this.email,
    required this.photoUrl,
    required this.phone,
    required this.role,
    required this.status,
    required this.provider,
  });

  factory AppUserModel.fromFirebaseUser(User user) {
    return AppUserModel(
      uid: user.uid,
      name: user.displayName ?? '',
      email: user.email ?? '',
      photoUrl: user.photoURL ?? '',
      phone: user.phoneNumber ?? '',
      role: 'customer',
      status: 'active',
      provider: 'google',
    );
  }

  factory AppUserModel.fromMap(Map<String, dynamic> map) {
    return AppUserModel(
      uid: map['uid'] ?? '',
      name: map['name'] ?? '',
      email: map['email'] ?? '',
      photoUrl: map['photoUrl'] ?? '',
      phone: map['phone'] ?? '',
      role: map['role'] ?? 'customer',
      status: map['status'] ?? 'active',
      provider: map['provider'] ?? 'google',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'name': name,
      'email': email,
      'photoUrl': photoUrl,
      'phone': phone,
      'role': role,
      'status': status,
      'provider': provider,
    };
  }
}