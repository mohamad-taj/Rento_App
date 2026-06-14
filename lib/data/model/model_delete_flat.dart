import 'package:json_annotation/json_annotation.dart';

part 'model_delete_flat.g.dart';

@JsonSerializable()
class model_delete_flat {
  String? message;

  model_delete_flat({this.message});

  factory  model_delete_flat.fromJson(Map<String, dynamic> json) => _$model_delete_flatFromJson(json);
      Map<String, dynamic> toJson() => _$model_delete_flatToJson(this);
}
