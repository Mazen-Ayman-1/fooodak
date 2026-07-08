import 'dart:convert';

class UserModel {
  final int id;
  final String email;
  final String name;
  final String favorites;

  UserModel(
   {

    required this.email,
    required this.favorites,
     required this.id,
     required this.name,
   }
  );
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'email': email,
      'favorites': favorites,
      'name': name,
    };
  }
  factory UserModel.fromJson(Map<String, dynamic> json)  {

    return UserModel(
      id: json['id'],
      email: json['email'],
      favorites: json['favorites'],
      name: json['name'],
    );
  }
}