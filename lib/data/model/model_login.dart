import 'package:json_annotation/json_annotation.dart';

part 'model_login.g.dart';

@JsonSerializable()
class model_login {
  String? message;
  @JsonKey(name: "User")
  User? user;
  @JsonKey(name: "Token")
  String? token;

  model_login({this.message, this.user, this.token});

  factory model_login.fromJson(Map<String, dynamic> json) =>
      _$model_loginFromJson(json);
  Map<String, dynamic> toJson() => _$model_loginToJson(this);
}

@JsonSerializable()
class User {
  int? id;
  @JsonKey(name: "first_name")
  String? firstName;
  @JsonKey(name: "last_name")
  String? lastName;
  String? role;
  String? status;
  @JsonKey(name: "phone_number")
  String? phoneNumber;
  @JsonKey(name: "date_of_birth")
  String? dateOfBirth;
  int? account;
  @JsonKey(name: "id_image")
  String? idImage;
  @JsonKey(name: "personal_image")
  String? personalImage;
  @JsonKey(name: "created_at")
  String? createdAt;
  @JsonKey(name: "updated_at")
  String? updatedAt;

  User(
      {this.id,
      this.firstName,
      this.lastName,
      this.role,
      this.status,
      this.phoneNumber,
      this.dateOfBirth,
      this.account,
      this.idImage,
      this.personalImage,
      this.createdAt,
      this.updatedAt});

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
  Map<String, dynamic> toJson() => _$UserToJson(this);
}
