import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user_feedback_app/features/feedback/domain/entities/feedback_media.dart';
import 'package:user_feedback_app/features/feedback/domain/repo/feedback_repo.dart';
import 'package:user_feedback_app/features/feedback/presentation/bloc/feedback_event.dart';
import 'package:user_feedback_app/features/feedback/presentation/bloc/feedback_state.dart';

class FeedbackBloc extends Bloc<FeedbackEvent, FeedbackState> {
  FeedbackBloc({required FeedbackRepo feedbackRepo})
      : _feedbackRepo = feedbackRepo,
        super(const FeedbackState()) {
    on<LoadFeedbackList>(_onLoadFeedbackList);
    on<LoadFeedbackById>(_onLoadFeedbackById);
    on<SaveFeedback>(_onSaveFeedback);
    on<ExportFeedbacks>(_onExportFeedbacks);
    on<PickImages>(_onPickImages);
    on<PickVideo>(_onPickVideo);
    on<RemoveSelectedMedia>(_onRemoveSelectedMedia);
  }

  final FeedbackRepo _feedbackRepo;

  Future<void> _onLoadFeedbackList(
    LoadFeedbackList event,
    Emitter<FeedbackState> emit,
  ) async {
    emit(state.copyWith(listStatus: LoadStatus.loading));
    try {
      final feedbacks = await _feedbackRepo.getFeedbackList();
      emit(
        state.copyWith(
          listStatus: LoadStatus.success,
          feedbacks: feedbacks,
          listErrorMessage: null,
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          listStatus: LoadStatus.error,
          listErrorMessage: error.toString(),
        ),
      );
    }
  }

  Future<void> _onLoadFeedbackById(
    LoadFeedbackById event,
    Emitter<FeedbackState> emit,
  ) async {
    emit(state.copyWith(detailStatus: LoadStatus.loading));
    try {
      final feedback = await _feedbackRepo.getFeedbackById(id: event.id);
      emit(
        state.copyWith(
          detailStatus: LoadStatus.success,
          selectedFeedback: feedback,
          detailErrorMessage: null,
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          detailStatus: LoadStatus.error,
          detailErrorMessage: error.toString(),
        ),
      );
    }
  }

  Future<void> _onSaveFeedback(
    SaveFeedback event,
    Emitter<FeedbackState> emit,
  ) async {
    emit(
      state.copyWith(
        operationStatus: OperationStatus.loading,
        operationErrorMessage: null,
      ),
    );

    var persistedMedia = <FeedbackMedia>[];
    try {
      persistedMedia = await _feedbackRepo.persistMedia(
        feedbackId: event.feedback.id,
        media: state.selectedMedia,
      );
      final feedback = event.feedback.copyWith(media: persistedMedia);
      await _feedbackRepo.saveFeedback(feedback: feedback);

      final updatedFeedbacks = state.listStatus == LoadStatus.success
          ? [
              ...state.feedbacks.where((item) => item.id != feedback.id),
              feedback,
            ]
          : state.feedbacks;
      emit(
        state.copyWith(
          operationStatus: OperationStatus.success,
          operationErrorMessage: null,
          successMessage: 'Feedback saved',
          selectedMedia: const [],
          feedbacks: updatedFeedbacks,
        ),
      );
    } catch (error) {
      if (persistedMedia.isNotEmpty) {
        try {
          await _feedbackRepo.deleteMediaFiles(media: persistedMedia);
        } catch (_) {
          // Preserve the save error; a failed cleanup can be handled separately.
        }
      }
      emit(
        state.copyWith(
          operationStatus: OperationStatus.error,
          operationErrorMessage: error.toString(),
        ),
      );
    }
  }

  Future<void> _onExportFeedbacks(
    ExportFeedbacks event,
    Emitter<FeedbackState> emit,
  ) async {
    emit(
      state.copyWith(
        operationStatus: OperationStatus.loading,
        operationErrorMessage: null,
      ),
    );
    try {
      final exportPath = await _feedbackRepo.exportFeedbacks();
      emit(
        state.copyWith(
          operationStatus: OperationStatus.success,
          operationErrorMessage: null,
          successMessage: 'Feedback saved to $exportPath',
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          operationStatus: OperationStatus.error,
          operationErrorMessage: error.toString(),
        ),
      );
    }
  }

  Future<void> _onPickImages(
    PickImages event,
    Emitter<FeedbackState> emit,
  ) async {
    emit(
      state.copyWith(
        mediaStatus: OperationStatus.loading,
        mediaErrorMessage: null,
      ),
    );
    try {
      final picked = await _feedbackRepo.pickImages();
      final merged = [...state.selectedMedia];
      for (final item in picked) {
        if (!merged.any((existing) => existing.localPath == item.localPath)) {
          merged.add(item);
        }
      }
      emit(
        state.copyWith(
          mediaStatus: OperationStatus.success,
          selectedMedia: merged,
          mediaErrorMessage: null,
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          mediaStatus: OperationStatus.error,
          mediaErrorMessage: error.toString(),
        ),
      );
    }
  }

  Future<void> _onPickVideo(
    PickVideo event,
    Emitter<FeedbackState> emit,
  ) async {
    emit(
      state.copyWith(
        mediaStatus: OperationStatus.loading,
        mediaErrorMessage: null,
      ),
    );
    try {
      final picked = await _feedbackRepo.pickVideo();
      final selectedMedia = picked == null ||
              state.selectedMedia.any((item) => item.localPath == picked.localPath)
          ? state.selectedMedia
          : [...state.selectedMedia, picked];
      emit(
        state.copyWith(
          mediaStatus: OperationStatus.success,
          selectedMedia: selectedMedia,
          mediaErrorMessage: null,
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          mediaStatus: OperationStatus.error,
          mediaErrorMessage: error.toString(),
        ),
      );
    }
  }

  void _onRemoveSelectedMedia(
    RemoveSelectedMedia event,
    Emitter<FeedbackState> emit,
  ) {
    emit(
      state.copyWith(
        selectedMedia: state.selectedMedia
            .where((item) => item.localPath != event.localPath)
            .toList(),
        mediaStatus: OperationStatus.success,
        mediaErrorMessage: null,
      ),
    );
  }
}
