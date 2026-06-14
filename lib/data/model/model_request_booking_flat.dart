import 'package:json_annotation/json_annotation.dart';

part 'model_request_booking_flat.g.dart';

@JsonSerializable()
class model_request_booking_flat {
  String? message;
  Booking? booking;

  model_request_booking_flat({this.message, this.booking});

  factory  model_request_booking_flat.fromJson(Map<String, dynamic> json) => _$model_request_booking_flatFromJson(json);
      Map<String, dynamic> toJson() => _$model_request_booking_flatToJson(this);
}
@JsonSerializable()

class Booking {
  @JsonKey(name: "user2_id")
  int? user2Id;
  @JsonKey(name: "user_id")
  int? userId;
  @JsonKey(name: "flat_id")
  String? flatId;
  @JsonKey(name: "start_date")
  String? startDate;
  @JsonKey(name: "end_date")
  String? endDate;
  String? status;
  @JsonKey(name: "updated_at")
  String? updatedAt;
  @JsonKey(name: "created_at")
  String? createdAt;
  int? id;

  Booking(
      {this.user2Id,
      this.userId,
      this.flatId,
      this.startDate,
      this.endDate,
      this.status,
      this.updatedAt,
      this.createdAt,
      this.id});

  factory  Booking.fromJson(Map<String, dynamic> json) => _$BookingFromJson(json);
      Map<String, dynamic> toJson() => _$BookingToJson(this);
}
