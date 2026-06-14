import 'package:json_annotation/json_annotation.dart';

part 'model_logout.g.dart';

@JsonSerializable()
class model_logout {
  String? message;

  model_logout({this.message});

  factory model_logout .fromJson(Map<String, dynamic> json) => _$model_logoutFromJson(json);
  Map<String, dynamic> toJson() => _$model_logoutToJson(this);
}
