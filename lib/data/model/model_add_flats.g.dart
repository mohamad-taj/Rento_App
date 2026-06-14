// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'model_add_flats.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

model_add_flats _$model_add_flatsFromJson(Map<String, dynamic> json) =>
    model_add_flats(
      message: json['message'] as String?,
      flat: json['flat'] == null
          ? null
          : Flat.fromJson(json['flat'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$model_add_flatsToJson(model_add_flats instance) =>
    <String, dynamic>{
      'message': instance.message,
      'flat': instance.flat,
    };

Flat _$FlatFromJson(Map<String, dynamic> json) => Flat(
      pricePerDay: json['price_per_day'] as String?,
      city: json['city'] as String?,
      area: json['area'] as String?,
      floor: json['floor'] as String?,
      rooms: json['rooms'] as String?,
      isFurnished: json['is_furnished'] as String?,
      furnitureCondition: json['furniture_condition'] as String?,
      address: json['address'] as String?,
      spacePerMeters: json['space_per_meters'] as String?,
      beds: json['beds'] as String?,
      flatFinishing: json['flat_finishing'] as String?,
      balcony: json['balcony'] as String?,
      parking: json['parking'] as String?,
      buildingGarden: json['building_garden'] as String?,
      solarEnergy: json['solar_energy'] as String?,
      yourFlatFeatures: json['your_flat_features'] as String?,
      userId: (json['user_id'] as num?)?.toInt(),
      image1: json['image1'] as String?,
      image2: json['image2'] as String?,
      image3: json['image3'] as String?,
      image4: json['image4'] as String?,
      image5: json['image5'] as String?,
      updatedAt: json['updated_at'] as String?,
      createdAt: json['created_at'] as String?,
      id: (json['id'] as num?)?.toInt(),
    );

Map<String, dynamic> _$FlatToJson(Flat instance) => <String, dynamic>{
      'price_per_day': instance.pricePerDay,
      'city': instance.city,
      'area': instance.area,
      'floor': instance.floor,
      'rooms': instance.rooms,
      'is_furnished': instance.isFurnished,
      'furniture_condition': instance.furnitureCondition,
      'address': instance.address,
      'space_per_meters': instance.spacePerMeters,
      'beds': instance.beds,
      'flat_finishing': instance.flatFinishing,
      'balcony': instance.balcony,
      'parking': instance.parking,
      'building_garden': instance.buildingGarden,
      'solar_energy': instance.solarEnergy,
      'your_flat_features': instance.yourFlatFeatures,
      'user_id': instance.userId,
      'image1': instance.image1,
      'image2': instance.image2,
      'image3': instance.image3,
      'image4': instance.image4,
      'image5': instance.image5,
      'updated_at': instance.updatedAt,
      'created_at': instance.createdAt,
      'id': instance.id,
    };
