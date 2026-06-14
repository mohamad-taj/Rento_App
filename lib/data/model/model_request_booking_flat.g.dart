// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'model_request_booking_flat.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

model_request_booking_flat _$model_request_booking_flatFromJson(
        Map<String, dynamic> json) =>
    model_request_booking_flat(
      message: json['message'] as String?,
      booking: json['booking'] == null
          ? null
          : Booking.fromJson(json['booking'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$model_request_booking_flatToJson(
        model_request_booking_flat instance) =>
    <String, dynamic>{
      'message': instance.message,
      'booking': instance.booking,
    };

Booking _$BookingFromJson(Map<String, dynamic> json) => Booking(
      user2Id: (json['user2_id'] as num?)?.toInt(),
      userId: (json['user_id'] as num?)?.toInt(),
      flatId: json['flat_id'] as String?,
      startDate: json['start_date'] as String?,
      endDate: json['end_date'] as String?,
      status: json['status'] as String?,
      updatedAt: json['updated_at'] as String?,
      createdAt: json['created_at'] as String?,
      id: (json['id'] as num?)?.toInt(),
    );

Map<String, dynamic> _$BookingToJson(Booking instance) => <String, dynamic>{
      'user2_id': instance.user2Id,
      'user_id': instance.userId,
      'flat_id': instance.flatId,
      'start_date': instance.startDate,
      'end_date': instance.endDate,
      'status': instance.status,
      'updated_at': instance.updatedAt,
      'created_at': instance.createdAt,
      'id': instance.id,
    };
