import 'package:json_annotation/json_annotation.dart';

part 'model_add_flats.g.dart';

@JsonSerializable()
class model_add_flats {
  String? message;
  Flat? flat;

  model_add_flats({this.message, this.flat});

  factory  model_add_flats.fromJson(Map<String, dynamic> json) => _$model_add_flatsFromJson(json);
      Map<String, dynamic> toJson() => _$model_add_flatsToJson(this);
}
@JsonSerializable()
class Flat {
    @JsonKey(name: "price_per_day")
  String? pricePerDay;
  String? city;
  String? area;
  String? floor;
  String? rooms;
    @JsonKey(name: "is_furnished")
  String? isFurnished;
    @JsonKey(name: "furniture_condition")
  String? furnitureCondition;
  String? address;
    @JsonKey(name: "space_per_meters")
  String? spacePerMeters;
  String? beds;
    @JsonKey(name: "flat_finishing")
  String? flatFinishing;
  String? balcony;
  String? parking;
    @JsonKey(name: "building_garden")
  String? buildingGarden;
    @JsonKey(name: "solar_energy")
  String? solarEnergy;
    @JsonKey(name: "your_flat_features")
  String? yourFlatFeatures;
    @JsonKey(name: "user_id")
  int? userId;
  String? image1;
  String? image2;
  String? image3;
  String? image4;
  String? image5;
    @JsonKey(name: "updated_at")
  String? updatedAt;
    @JsonKey(name: "created_at")
  String? createdAt;
  int? id;

  Flat(
      {this.pricePerDay,
      this.city,
      this.area,
      this.floor,
      this.rooms,
      this.isFurnished,
      this.furnitureCondition,
      this.address,
      this.spacePerMeters,
      this.beds,
      this.flatFinishing,
      this.balcony,
      this.parking,
      this.buildingGarden,
      this.solarEnergy,
      this.yourFlatFeatures,
      this.userId,
      this.image1,
      this.image2,
      this.image3,
      this.image4,
      this.image5,
      this.updatedAt,
      this.createdAt,
      this.id});

  factory  Flat.fromJson(Map<String, dynamic> json) => _$FlatFromJson(json);
      Map<String, dynamic> toJson() => _$FlatToJson(this);
}
