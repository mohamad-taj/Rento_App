import 'package:json_annotation/json_annotation.dart';

part 'model_show_requests.g.dart';

@JsonSerializable()
class model_show_requests {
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
  @JsonKey(name: "is_outdated")
  bool? isOutdated;
  User2? user2;
  Flat? flat;

  model_show_requests(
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
      this.isOutdated,
      this.user2,
      this.flat});

      factory  model_show_requests.fromJson(Map<String, dynamic> json) => _$model_show_requestsFromJson(json);

  get account => null;
      Map<String, dynamic> toJson() => _$model_show_requestsToJson(this);
}
@JsonSerializable()
class User2 {
  int? id;
  @JsonKey(name: "first_name")
  String? firstName;
  @JsonKey(name: "last_name")
  String? lastName;
  String? role;
  String? status;
  @JsonKey(name: "phone_number")
  String? phoneNumber;
  @JsonKey(name: "date_of_birth")
  String? dateOfBirth;
  int? account;
  @JsonKey(name: "id_image")
  String? idImage;
  @JsonKey(name: "personal_image")
  String? personalImage;
  @JsonKey(name: "created_at")
  String? createdAt;
  @JsonKey(name: "updated_at")
  String? updatedAt;

  User2(
      {this.id,
      this.firstName,
      this.lastName,
      this.role,
      this.status,
      this.phoneNumber,
      this.dateOfBirth,
      this.account,
      this.idImage,
      this.personalImage,
      this.createdAt,
      this.updatedAt});

      factory  User2.fromJson(Map<String, dynamic> json) => _$User2FromJson(json);
      Map<String, dynamic> toJson() => _$User2ToJson(this);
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
  dynamic furnitureCondition;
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
  dynamic image4;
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
