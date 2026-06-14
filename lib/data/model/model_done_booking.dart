import 'package:json_annotation/json_annotation.dart';

part 'model_done_booking.g.dart';

@JsonSerializable()
class model_done_booking {
  int? id;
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
  @JsonKey(name: "created_at")
  String? createdAt;
  @JsonKey(name: "updated_at")
  String? updatedAt;
  int? rating;
  @JsonKey(name: "edit_parent_id")
  dynamic editParentId;
  Flat? flat;

  model_done_booking(
      {this.id,
      this.userId,
      this.user2Id,
      this.flatId,
      this.startDate,
      this.endDate,
      this.status,
      this.createdAt,
      this.updatedAt,
      this.rating,
      this.editParentId,
      this.flat});

      
      factory  model_done_booking.fromJson(Map<String, dynamic> json) => _$model_done_bookingFromJson(json);
      Map<String, dynamic> toJson() => _$model_done_bookingToJson(this);
}
@JsonSerializable()
class Flat {
  int? id;
  @JsonKey(name: "user_id")
  int? userId;
  @JsonKey(name: "price_per_day")
  int? pricePerDay;
  String? city;
  String? area;
  String? floor;
  String? rooms;
  @JsonKey(name: "is_furnished")
  String? isFurnished;
  String? address;
  @JsonKey(name: "space_per_meters")
  int? spacePerMeters;
  String? beds;
  @JsonKey(name: "furniture_condition")
  String? furnitureCondition;
  @JsonKey(name: "flat_finishing")
  String? flatFinishing;
  String? balcony;
  String? conditioning;
  String? parking;
  @JsonKey(name: "building_garden")
  String? buildingGarden;
  @JsonKey(name: "solar_energy")
  String? solarEnergy;
  @JsonKey(name: "your_flat_features")
  String? yourFlatFeatures;
  String? image1;
  String? image2;
  String? image3;
  String? image4;
  dynamic image5;
  @JsonKey(name: "created_at")
  String? createdAt;
  @JsonKey(name: "updated_at")
  String? updatedAt;
  int? rentable;
  int? rating;
  @JsonKey(name: "num_of_ratings")
  int? numOfRatings;
  @JsonKey(name: "deleted_at")
  dynamic deletedAt;

  Flat(
      {this.id,
      this.userId,
      this.pricePerDay,
      this.city,
      this.area,
      this.floor,
      this.rooms,
      this.isFurnished,
      this.address,
      this.spacePerMeters,
      this.beds,
      this.furnitureCondition,
      this.flatFinishing,
      this.balcony,
      this.conditioning,
      this.parking,
      this.buildingGarden,
      this.solarEnergy,
      this.yourFlatFeatures,
      this.image1,
      this.image2,
      this.image3,
      this.image4,
      this.image5,
      this.createdAt,
      this.updatedAt,
      this.rentable,
      this.rating,
      this.numOfRatings,
      this.deletedAt});

      
      factory  Flat.fromJson(Map<String, dynamic> json) => _$FlatFromJson(json);
      Map<String, dynamic> toJson() => _$FlatToJson(this);
}
