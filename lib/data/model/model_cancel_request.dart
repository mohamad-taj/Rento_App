import 'package:json_annotation/json_annotation.dart';

part 'model_cancel_request.g.dart';
@JsonSerializable()

class model_cancel_request {
  String? message;

  model_cancel_request({this.message});

  factory model_cancel_request.fromJson(Map<String, dynamic> json) => _$model_cancel_requestFromJson(json);
  Map<String, dynamic> toJson() => _$model_cancel_requestToJson(this);
}
