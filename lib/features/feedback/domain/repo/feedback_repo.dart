import 'package:user_feedback_app/features/feedback/domain/entities/feedback.dart';
import 'package:user_feedback_app/features/feedback/domain/entities/feedback_media.dart';

abstract class FeedbackRepo {
  Future<void> saveFeedback({required Feedback feedback});

  Future<List<Feedback>> getFeedbackList();

  Future<Feedback?> getFeedbackById({required String id});

  Future<String> exportFeedbacks();

  Future<List<FeedbackMedia>> pickImages();

  Future<FeedbackMedia?> pickVideo();

  Future<List<FeedbackMedia>> persistMedia({
    required String feedbackId,
    required List<FeedbackMedia> media,
  });

  Future<void> deleteMediaFiles({required List<FeedbackMedia> media});
}
