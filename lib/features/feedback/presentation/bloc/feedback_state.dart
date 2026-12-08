import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/feedback.dart';
import '../../domain/entities/feedback_media.dart';

part 'feedback_state.freezed.dart';

enum LoadStatus { initial, loading, success, error }

enum OperationStatus { initial, loading, success, error }

@freezed
abstract class FeedbackState with _$FeedbackState {
  const factory FeedbackState({
    @Default(LoadStatus.initial) LoadStatus listStatus,
    @Default(LoadStatus.initial) LoadStatus detailStatus,
    @Default(OperationStatus.initial) OperationStatus operationStatus,
    @Default(OperationStatus.initial) OperationStatus mediaStatus,
    @Default([]) List<Feedback> feedbacks,
    @Default([]) List<FeedbackMedia> selectedMedia,
    Feedback? selectedFeedback,
    String? listErrorMessage,
    String? detailErrorMessage,
    String? operationErrorMessage,
    String? mediaErrorMessage,
    String? successMessage,
  }) = _FeedbackState;
}
