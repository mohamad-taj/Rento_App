// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'model_login.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

model_login _$model_loginFromJson(Map<String, dynamic> json) => model_login(
      message: json['message'] as String?,
      user: json['User'] == null
          ? null
          : User.fromJson(json['User'] as Map<String, dynamic>),
      token: json['Token'] as String?,
    );

Map<String, dynamic> _$model_loginToJson(model_login instance) =>
    <String, dynamic>{
      'message': instance.message,
      'User': instance.user,
      'Token': instance.token,
    };

User _$UserFromJson(Map<String, dynamic> json) => User(
      id: (json['id'] as num?)?.toInt(),
      firstName: json['first_name'] as String?,
      lastName: json['last_name'] as String?,
      role: json['role'] as String?,
      status: json['status'] as String?,
      phoneNumber: json['phone_number'] as String?,
      dateOfBirth: json['date_of_birth'] as String?,
      account: (json['account'] as num?)?.toInt(),
      idImage: json['id_image'] as String?,
      personalImage: json['personal_image'] as String?,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
    );

Map<String, dynamic> _$UserToJson(User instance) => <String, dynamic>{
      'id': instance.id,
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'role': instance.role,
      'status': instance.status,
      'phone_number': instance.phoneNumber,
      'date_of_birth': instance.dateOfBirth,
      'account': instance.account,
      'id_image': instance.idImage,
      'personal_image': instance.personalImage,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };
