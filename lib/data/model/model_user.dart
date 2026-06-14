import 'package:json_annotation/json_annotation.dart';

part 'model_user.g.dart';

@JsonSerializable()
class model_user {
  int? id;
  @JsonKey(name: "first_name")
  String? firstName;
  @JsonKey(name: "last_name")
  String? lastName;
  String? role;
  String? status;
  @JsonKey(name: "phone_number")
  String? phoneNumber;
  String? dateOfBirth;
  int? account;
  String? idImage;
  @JsonKey(name: "personal_image")
  String? personalImage;
  String? createdAt;
  String? updatedAt;

  model_user(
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

  factory model_user.fromJson(Map<String, dynamic> json) =>
      _$model_userFromJson(json);
  Map<String, dynamic> toJson() => _$model_userToJson(this);
}
