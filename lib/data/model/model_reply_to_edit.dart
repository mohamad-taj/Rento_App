import 'package:json_annotation/json_annotation.dart';

part 'model_reply_to_edit.g.dart';

@JsonSerializable()
class model_reply_to_edit {
  String? message;

  model_reply_to_edit({this.message});

  factory  model_reply_to_edit.fromJson(Map<String, dynamic> json) => _$model_reply_to_editFromJson(json);
      Map<String, dynamic> toJson() => _$model_reply_to_editToJson(this);
}