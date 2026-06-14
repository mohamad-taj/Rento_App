import 'package:json_annotation/json_annotation.dart';

part 'model_edit_booking.g.dart';

@JsonSerializable()
class model_edit_booking {
  String? message;
  Data? data;

  model_edit_booking({this.message, this.data});

 factory  model_edit_booking.fromJson(Map<String, dynamic> json) => _$model_edit_bookingFromJson(json);
      Map<String, dynamic> toJson() => _$model_edit_bookingToJson(this);
}
@JsonSerializable()
class Data {
  @JsonKey(name: "edit_parent_id")
  int? editParentId;
  @JsonKey(name: "user_id")
  int? userId;
  @JsonKey(name: "user2_id")
  int? user2Id;
  @JsonKey(name: "flat_id")
  int? flatId;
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

  Data(
      {this.editParentId,
      this.userId,
      this.user2Id,
      this.flatId,
      this.startDate,
      this.endDate,
      this.status,
      this.updatedAt,
      this.createdAt,
      this.id});
      
factory  Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);
      Map<String, dynamic> toJson() => _$DataToJson(this);
}
