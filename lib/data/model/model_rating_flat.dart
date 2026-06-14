import 'package:json_annotation/json_annotation.dart';

part 'model_rating_flat.g.dart';

@JsonSerializable()
class model_rating_flat {
  String? message;

  model_rating_flat({this.message});

  factory  model_rating_flat.fromJson(Map<String, dynamic> json) => _$model_rating_flatFromJson(json);
      Map<String, dynamic> toJson() => _$model_rating_flatToJson(this);
}
