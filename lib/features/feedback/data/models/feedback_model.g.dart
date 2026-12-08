// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'feedback_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FeedbackModel _$FeedbackModelFromJson(
  Map<String, dynamic> json,
) => _FeedbackModel(
  id: json['id'] as String,
  user: UserModel.fromJson(json['user'] as Map<String, dynamic>),
  submitter: SubmitterModel.fromJson(json['submitter'] as Map<String, dynamic>),
  deviceModel: json['deviceModel'] as String,
  issue: json['issue'] as String,
  description: json['description'] as String,
  media:
      (json['media'] as List<dynamic>?)
          ?.map((e) => FeedbackMediaModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$FeedbackModelToJson(_FeedbackModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user': instance.user,
      'submitter': instance.submitter,
      'deviceModel': instance.deviceModel,
      'issue': instance.issue,
      'description': instance.description,
      'media': instance.media,
    };
