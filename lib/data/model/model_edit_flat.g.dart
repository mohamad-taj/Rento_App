// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'model_edit_flat.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

model_edit_flat _$model_edit_flatFromJson(Map<String, dynamic> json) =>
    model_edit_flat(
      message: json['message'] as String?,
      flat: json['flat'] == null
          ? null
          : Flat.fromJson(json['flat'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$model_edit_flatToJson(model_edit_flat instance) =>
    <String, dynamic>{
      'message': instance.message,
      'flat': instance.flat,
    };

Flat _$FlatFromJson(Map<String, dynamic> json) => Flat(
      id: (json['id'] as num?)?.toInt(),
      userId: (json['user_id'] as num?)?.toInt(),
      pricePerDay: json['price_per_day'] as String?,
      city: json['city'] as String?,
      area: json['area'] as String?,
      floor: json['floor'] as String?,
      rooms: json['rooms'] as String?,
      isFurnished: json['is_furnished'] as String?,
      address: json['address'] as String?,
      spacePerMeters: (json['space_per_meters'] as num?)?.toInt(),
      beds: json['beds'] as String?,
      furnitureCondition: json['furniture_condition'],
      flatFinishing: json['flat_finishing'] as String?,
      balcony: json['balcony'] as String?,
      conditioning: json['conditioning'] as String?,
      parking: json['parking'] as String?,
      buildingGarden: json['building_garden'] as String?,
      solarEnergy: json['solar_energy'] as String?,
      yourFlatFeatures: json['your_flat_features'] as String?,
      image1: json['image1'] as String?,
      image2: json['image2'] as String?,
      image3: json['image3'] as String?,
      image4: json['image4'],
      image5: json['image5'],
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
      rentable: (json['rentable'] as num?)?.toInt(),
      rating: (json['rating'] as num?)?.toInt(),
      numOfRatings: (json['num_of_ratings'] as num?)?.toInt(),
      deletedAt: json['deleted_at'],
    );

Map<String, dynamic> _$FlatToJson(Flat instance) => <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'price_per_day': instance.pricePerDay,
      'city': instance.city,
      'area': instance.area,
      'floor': instance.floor,
      'rooms': instance.rooms,
      'is_furnished': instance.isFurnished,
      'address': instance.address,
      'space_per_meters': instance.spacePerMeters,
      'beds': instance.beds,
      'furniture_condition': instance.furnitureCondition,
      'flat_finishing': instance.flatFinishing,
      'balcony': instance.balcony,
      'conditioning': instance.conditioning,
      'parking': instance.parking,
      'building_garden': instance.buildingGarden,
      'solar_energy': instance.solarEnergy,
      'your_flat_features': instance.yourFlatFeatures,
      'image1': instance.image1,
      'image2': instance.image2,
      'image3': instance.image3,
      'image4': instance.image4,
      'image5': instance.image5,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
      'rentable': instance.rentable,
      'rating': instance.rating,
      'num_of_ratings': instance.numOfRatings,
      'deleted_at': instance.deletedAt,
    };
