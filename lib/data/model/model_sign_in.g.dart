// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'model_sign_in.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

model_sign_in _$model_sign_inFromJson(Map<String, dynamic> json) =>
    model_sign_in(
      phoneNumber: json['phone_number'] as String?,
      firstName: json['first_name'] as String?,
      lastName: json['last_name'] as String?,
      dateOfBirth: json['date_of_birth'] as String?,
      idImage: json['id_image'] as String?,
      personalImage: json['personal_image'] as String?,
      updatedAt: json['updatedAt'] as String?,
      createdAt: json['createdAt'] as String?,
      id: (json['id'] as num?)?.toInt(),
    );

Map<String, dynamic> _$model_sign_inToJson(model_sign_in instance) =>
    <String, dynamic>{
      'phone_number': instance.phoneNumber,
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'date_of_birth': instance.dateOfBirth,
      'id_image': instance.idImage,
      'personal_image': instance.personalImage,
      'updatedAt': instance.updatedAt,
      'createdAt': instance.createdAt,
      'id': instance.id,
    };
