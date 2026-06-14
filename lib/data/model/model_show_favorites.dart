import 'package:json_annotation/json_annotation.dart';
part 'model_show_favorites.g.dart';

@JsonSerializable()
class model_show_favorites {
  int? id;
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
  String? image5;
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
  Pivot? pivot;

  model_show_favorites(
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
      this.deletedAt,
      this.pivot});

  factory model_show_favorites.fromJson(Map<String, dynamic> json) =>
      _$model_show_favoritesFromJson(json);
  Map<String, dynamic> toJson() => _$model_show_favoritesToJson(this);
}

@JsonSerializable()
class Pivot {
  @JsonKey(name: "user_id")
  int? userId;
  @JsonKey(name: "flat_id")
  int? flatId;
  Pivot({this.userId, this.flatId});
  factory Pivot.fromJson(Map<String, dynamic> json) => _$PivotFromJson(json);
  Map<String, dynamic> toJson() => _$PivotToJson(this);
}
