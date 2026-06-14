import 'package:json_annotation/json_annotation.dart';

part 'model_reject_request.g.dart';

@JsonSerializable()
class model_reject_request {
  String? message;

  model_reject_request({this.message});

  factory model_reject_request.fromJson(Map<String, dynamic> json) =>
      _$model_reject_requestFromJson(json);
  Map<String, dynamic> toJson() => _$model_reject_requestToJson(this);
}
