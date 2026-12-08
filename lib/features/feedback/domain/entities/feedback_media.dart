import 'package:freezed_annotation/freezed_annotation.dart';

part 'feedback_media.freezed.dart';

/// The supported media kinds for a feedback attachment.
enum FeedbackMediaType { image, video }

/// Metadata for an image or video attached to feedback.

@freezed
abstract class FeedbackMedia with _$FeedbackMedia {
  const factory FeedbackMedia({
    /// Absolute local device path to the image or video file.
    required String localPath,
    required FeedbackMediaType type,
    String? fileName,
    String? mimeType,
    int? sizeBytes,
  }) = _FeedbackMedia;
}
