import 'package:image_picker/image_picker.dart';
import 'package:user_feedback_app/features/feedback/data/models/feedback_media_model.dart';

/// Selects images and videos from the device's media library.
class DeviceMediaPicker {
  DeviceMediaPicker({ImagePicker? picker}) : _picker = picker ?? ImagePicker();

  final ImagePicker _picker;

  /// Lets the user select multiple images. An empty list means they cancelled.
  Future<List<FeedbackMediaModel>> pickImages() async {
    final files = await _picker.pickMultiImage();
    return Future.wait(
      files.map(
        (file) => _toFeedbackMedia(file, FeedbackMediaModelType.image),
      ),
    );
  }

  /// Lets the user select one video. `null` means they cancelled.
  Future<FeedbackMediaModel?> pickVideo() async {
    final file = await _picker.pickVideo(source: ImageSource.gallery);
    if (file == null) return null;
    return _toFeedbackMedia(file, FeedbackMediaModelType.video);
  }

  Future<FeedbackMediaModel> _toFeedbackMedia(
    XFile file,
    FeedbackMediaModelType type,
  ) async {
    return FeedbackMediaModel(
      localPath: file.path,
      type: type,
      fileName: file.name,
      mimeType: file.mimeType,
      sizeBytes: await file.length(),
    );
  }
}
