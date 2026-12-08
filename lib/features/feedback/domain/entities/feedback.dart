import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:user_feedback_app/features/feedback/domain/entities/submitter.dart';
import 'package:user_feedback_app/features/feedback/domain/entities/feedback_media.dart';

import '../../../auth/domain/entities/user.dart';

part 'feedback.freezed.dart';

@freezed
abstract class Feedback  with _$Feedback {
  const factory Feedback({
    required String id,
    required User user,
    required Submitter submitter,
    required String deviceModel,
    required String issue,
    required String description,
    @Default([]) List<FeedbackMedia> media,
  }) = _Feedback;
}