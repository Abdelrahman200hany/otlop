import 'package:otlob/feature/auth/domain/entity/user_entity.dart';

class UserModel {
  final String firstname, lastname, email, password;

  UserModel({
    required this.firstname,
    required this.lastname,
    required this.email,
    required this.password,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      firstname: json['firstname'],
      lastname: json['lastname'],
      email: json['email'],
      password: json['password'],
    );
  }

  factory UserModel.fromEntity(UserEntity userEntity) {
    return UserModel(
      email: userEntity.email,
      password: userEntity.password,
      firstname: userEntity.firstname,
      lastname: userEntity.lastname,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'firstname': firstname,
      'lastname': lastname,
      'email': email,
      'password': password,
    };
  }
}
