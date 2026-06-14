import 'package:json_annotation/json_annotation.dart';

part 'model_edit_flat.g.dart';

@JsonSerializable()
class model_edit_flat {
  String? message;
  Flat? flat;

  model_edit_flat({this.message, this.flat});

  factory  model_edit_flat.fromJson(Map<String, dynamic> json) => _$model_edit_flatFromJson(json);
      Map<String, dynamic> toJson() => _$model_edit_flatToJson(this);
}
@JsonSerializable()

class Flat {
  int? id;
  @JsonKey(name: "user_id")
  int? userId;
  @JsonKey(name: "price_per_day")
  String? pricePerDay;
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
  dynamic  furnitureCondition;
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
  dynamic  image4;
  dynamic  image5;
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
