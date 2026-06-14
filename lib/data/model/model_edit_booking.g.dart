// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'model_edit_booking.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

model_edit_booking _$model_edit_bookingFromJson(Map<String, dynamic> json) =>
    model_edit_booking(
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : Data.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$model_edit_bookingToJson(model_edit_booking instance) =>
    <String, dynamic>{
      'message': instance.message,
      'data': instance.data,
    };

Data _$DataFromJson(Map<String, dynamic> json) => Data(
      editParentId: (json['edit_parent_id'] as num?)?.toInt(),
      userId: (json['user_id'] as num?)?.toInt(),
      user2Id: (json['user2_id'] as num?)?.toInt(),
      flatId: (json['flat_id'] as num?)?.toInt(),
      startDate: json['start_date'] as String?,
      endDate: json['end_date'] as String?,
      status: json['status'] as String?,
      updatedAt: json['updated_at'] as String?,
      createdAt: json['created_at'] as String?,
      id: (json['id'] as num?)?.toInt(),
    );

Map<String, dynamic> _$DataToJson(Data instance) => <String, dynamic>{
      'edit_parent_id': instance.editParentId,
      'user_id': instance.userId,
      'user2_id': instance.user2Id,
      'flat_id': instance.flatId,
      'start_date': instance.startDate,
      'end_date': instance.endDate,
      'status': instance.status,
      'updated_at': instance.updatedAt,
      'created_at': instance.createdAt,
      'id': instance.id,
    };
