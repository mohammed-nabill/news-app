import 'package:hive_ce_flutter/adapters.dart';

part 'user_model.g.dart';

@HiveType(typeId: 0)
class UserModel {
  @HiveField(0)
  final String name;

  @HiveField(1)
  final String email;

  @HiveField(2)
  final String? password;

  @HiveField(3)
  final String? country;

  UserModel({
    required this.name,
    required this.email,
    this.password,
    this.country,
  });

  UserModel copyWith({
    String? name,
    String? email,
    String? password,
    String? country,
  }) {
    return UserModel(
      name: name ?? this.name,
      email: email ?? this.email,
      password: password ?? this.password,
      country: country ?? this.country,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'email': email,
      'password': password,
      'country': country,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      name: map['name'] is String ? map['name'] as String : '',
      email: map['email'] is String ? map['email'] as String : '',
      password: map['password'] is String ? map['password'] as String : null,
      country: map['country'] is String ? map['country'] as String : null,
    );
  }
}
