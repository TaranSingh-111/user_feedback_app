import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:user_feedback_app/features/feedback/domain/entities/feedback_media.dart';

part 'feedback_media_model.freezed.dart';
part 'feedback_media_model.g.dart';

enum FeedbackMediaModelType { image, video }

@freezed
abstract class FeedbackMediaModel with _$FeedbackMediaModel {
  const factory FeedbackMediaModel({
    required String localPath,
    required FeedbackMediaModelType type,
    String? fileName,
    String? mimeType,
    int? sizeBytes,
  }) = _FeedbackMediaModel;

  factory FeedbackMediaModel.fromJson(Map<String, dynamic> json) =>
      _$FeedbackMediaModelFromJson(json);
}

extension FeedbackMediaModelMapper on FeedbackMediaModel {
  FeedbackMedia toEntity() {
    return FeedbackMedia(
      localPath: localPath,
      type: FeedbackMediaType.values.byName(type.name),
      fileName: fileName,
      mimeType: mimeType,
      sizeBytes: sizeBytes,
    );
  }
}

extension FeedbackMediaEntityMapper on FeedbackMedia {
  FeedbackMediaModel toModel() {
    return FeedbackMediaModel(
      localPath: localPath,
      type: FeedbackMediaModelType.values.byName(type.name),
      fileName: fileName,
      mimeType: mimeType,
      sizeBytes: sizeBytes,
    );
  }
}
