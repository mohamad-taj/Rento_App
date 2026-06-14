import 'package:json_annotation/json_annotation.dart';

part 'model_sign_in.g.dart';

@JsonSerializable()
class model_sign_in {
  @JsonKey(name: "phone_number")
  String? phoneNumber;
  @JsonKey(name: "first_name")
  String? firstName;
  @JsonKey(name: "last_name")
  String? lastName;
  @JsonKey(name: "date_of_birth")
  String? dateOfBirth;
  @JsonKey(name: "id_image")
  String? idImage;
  @JsonKey(name: "personal_image")
  String? personalImage;
  String? updatedAt;
  String? createdAt;
  int? id;
  model_sign_in(
      {this.phoneNumber,
      this.firstName,
      this.lastName,
      this.dateOfBirth,
      this.idImage,
      this.personalImage,
      this.updatedAt,
      this.createdAt,
      this.id});

  factory model_sign_in.fromJson(Map<String, dynamic> json) =>
      _$model_sign_inFromJson(json);
  Map<String, dynamic> toJson() => _$model_sign_inToJson(this);
}
