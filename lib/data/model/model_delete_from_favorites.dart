import 'package:json_annotation/json_annotation.dart';

part 'model_delete_from_favorites.g.dart';
@JsonSerializable()
class model_delete_from_favorites {
  String? message;

  model_delete_from_favorites({this.message});

  factory model_delete_from_favorites.fromJson(Map<String, dynamic> json) => _$model_delete_from_favoritesFromJson(json);
  Map<String, dynamic> toJson() => _$model_delete_from_favoritesToJson(this);
}
