import 'package:json_annotation/json_annotation.dart';

part 'model_add_to_favorites.g.dart';
@JsonSerializable()

class model_add_to_favorites {
  String? message;

  model_add_to_favorites({this.message});

  factory  model_add_to_favorites.fromJson(Map<String, dynamic> json) => _$model_add_to_favoritesFromJson(json);
      Map<String, dynamic> toJson() => _$model_add_to_favoritesToJson(this);
}
