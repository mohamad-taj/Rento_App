// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'model_user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

model_user _$model_userFromJson(Map<String, dynamic> json) => model_user(
      id: (json['id'] as num?)?.toInt(),
      firstName: json['first_name'] as String?,
      lastName: json['last_name'] as String?,
      role: json['role'] as String?,
      status: json['status'] as String?,
      phoneNumber: json['phone_number'] as String?,
      dateOfBirth: json['dateOfBirth'] as String?,
      account: (json['account'] as num?)?.toInt(),
      idImage: json['idImage'] as String?,
      personalImage: json['personal_image'] as String?,
      createdAt: json['createdAt'] as String?,
      updatedAt: json['updatedAt'] as String?,
    );

Map<String, dynamic> _$model_userToJson(model_user instance) =>
    <String, dynamic>{
      'id': instance.id,
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'role': instance.role,
      'status': instance.status,
      'phone_number': instance.phoneNumber,
      'dateOfBirth': instance.dateOfBirth,
      'account': instance.account,
      'idImage': instance.idImage,
      'personal_image': instance.personalImage,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
    };
