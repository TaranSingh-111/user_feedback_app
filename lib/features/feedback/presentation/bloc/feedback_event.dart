import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:user_feedback_app/features/feedback/domain/entities/feedback.dart';

part 'feedback_event.freezed.dart';

@freezed
sealed class FeedbackEvent with _$FeedbackEvent {
  const factory FeedbackEvent.loadFeedbackList() = LoadFeedbackList;

  const factory FeedbackEvent.loadFeedbackById({required String id}) =
      LoadFeedbackById;

  const factory FeedbackEvent.saveFeedback({required Feedback feedback}) =
      SaveFeedback;

  const factory FeedbackEvent.exportFeedbacks() = ExportFeedbacks;

  const factory FeedbackEvent.pickImages() = PickImages;

  const factory FeedbackEvent.pickVideo() = PickVideo;

  const factory FeedbackEvent.removeSelectedMedia({required String localPath}) =
      RemoveSelectedMedia;
}
