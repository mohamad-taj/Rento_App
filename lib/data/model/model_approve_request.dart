import 'package:json_annotation/json_annotation.dart';

part 'model_approve_request.g.dart';

@JsonSerializable()
class model_approve_request {
  String? message;

  model_approve_request({this.message});

  factory model_approve_request.fromJson(Map<String, dynamic> json) =>
      _$model_approve_requestFromJson(json);
  Map<String, dynamic> toJson() => _$model_approve_requestToJson(this);
}
