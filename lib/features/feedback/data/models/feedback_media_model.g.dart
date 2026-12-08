// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'feedback_media_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FeedbackMediaModel _$FeedbackMediaModelFromJson(Map<String, dynamic> json) =>
    _FeedbackMediaModel(
      localPath: json['localPath'] as String,
      type: $enumDecode(_$FeedbackMediaModelTypeEnumMap, json['type']),
      fileName: json['fileName'] as String?,
      mimeType: json['mimeType'] as String?,
      sizeBytes: (json['sizeBytes'] as num?)?.toInt(),
    );

Map<String, dynamic> _$FeedbackMediaModelToJson(_FeedbackMediaModel instance) =>
    <String, dynamic>{
      'localPath': instance.localPath,
      'type': _$FeedbackMediaModelTypeEnumMap[instance.type]!,
      'fileName': instance.fileName,
      'mimeType': instance.mimeType,
      'sizeBytes': instance.sizeBytes,
    };

const _$FeedbackMediaModelTypeEnumMap = {
  FeedbackMediaModelType.image: 'image',
  FeedbackMediaModelType.video: 'video',
};
