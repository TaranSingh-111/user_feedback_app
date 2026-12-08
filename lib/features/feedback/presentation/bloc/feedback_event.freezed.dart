// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'feedback_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$FeedbackEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FeedbackEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'FeedbackEvent()';
}


}

/// @nodoc
class $FeedbackEventCopyWith<$Res>  {
$FeedbackEventCopyWith(FeedbackEvent _, $Res Function(FeedbackEvent) __);
}


/// Adds pattern-matching-related methods to [FeedbackEvent].
extension FeedbackEventPatterns on FeedbackEvent {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( LoadFeedbackList value)?  loadFeedbackList,TResult Function( LoadFeedbackById value)?  loadFeedbackById,TResult Function( SaveFeedback value)?  saveFeedback,TResult Function( ExportFeedbacks value)?  exportFeedbacks,TResult Function( PickImages value)?  pickImages,TResult Function( PickVideo value)?  pickVideo,TResult Function( RemoveSelectedMedia value)?  removeSelectedMedia,required TResult orElse(),}){
final _that = this;
switch (_that) {
case LoadFeedbackList() when loadFeedbackList != null:
return loadFeedbackList(_that);case LoadFeedbackById() when loadFeedbackById != null:
return loadFeedbackById(_that);case SaveFeedback() when saveFeedback != null:
return saveFeedback(_that);case ExportFeedbacks() when exportFeedbacks != null:
return exportFeedbacks(_that);case PickImages() when pickImages != null:
return pickImages(_that);case PickVideo() when pickVideo != null:
return pickVideo(_that);case RemoveSelectedMedia() when removeSelectedMedia != null:
return removeSelectedMedia(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( LoadFeedbackList value)  loadFeedbackList,required TResult Function( LoadFeedbackById value)  loadFeedbackById,required TResult Function( SaveFeedback value)  saveFeedback,required TResult Function( ExportFeedbacks value)  exportFeedbacks,required TResult Function( PickImages value)  pickImages,required TResult Function( PickVideo value)  pickVideo,required TResult Function( RemoveSelectedMedia value)  removeSelectedMedia,}){
final _that = this;
switch (_that) {
case LoadFeedbackList():
return loadFeedbackList(_that);case LoadFeedbackById():
return loadFeedbackById(_that);case SaveFeedback():
return saveFeedback(_that);case ExportFeedbacks():
return exportFeedbacks(_that);case PickImages():
return pickImages(_that);case PickVideo():
return pickVideo(_that);case RemoveSelectedMedia():
return removeSelectedMedia(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( LoadFeedbackList value)?  loadFeedbackList,TResult? Function( LoadFeedbackById value)?  loadFeedbackById,TResult? Function( SaveFeedback value)?  saveFeedback,TResult? Function( ExportFeedbacks value)?  exportFeedbacks,TResult? Function( PickImages value)?  pickImages,TResult? Function( PickVideo value)?  pickVideo,TResult? Function( RemoveSelectedMedia value)?  removeSelectedMedia,}){
final _that = this;
switch (_that) {
case LoadFeedbackList() when loadFeedbackList != null:
return loadFeedbackList(_that);case LoadFeedbackById() when loadFeedbackById != null:
return loadFeedbackById(_that);case SaveFeedback() when saveFeedback != null:
return saveFeedback(_that);case ExportFeedbacks() when exportFeedbacks != null:
return exportFeedbacks(_that);case PickImages() when pickImages != null:
return pickImages(_that);case PickVideo() when pickVideo != null:
return pickVideo(_that);case RemoveSelectedMedia() when removeSelectedMedia != null:
return removeSelectedMedia(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loadFeedbackList,TResult Function( String id)?  loadFeedbackById,TResult Function( Feedback feedback)?  saveFeedback,TResult Function()?  exportFeedbacks,TResult Function()?  pickImages,TResult Function()?  pickVideo,TResult Function( String localPath)?  removeSelectedMedia,required TResult orElse(),}) {final _that = this;
switch (_that) {
case LoadFeedbackList() when loadFeedbackList != null:
return loadFeedbackList();case LoadFeedbackById() when loadFeedbackById != null:
return loadFeedbackById(_that.id);case SaveFeedback() when saveFeedback != null:
return saveFeedback(_that.feedback);case ExportFeedbacks() when exportFeedbacks != null:
return exportFeedbacks();case PickImages() when pickImages != null:
return pickImages();case PickVideo() when pickVideo != null:
return pickVideo();case RemoveSelectedMedia() when removeSelectedMedia != null:
return removeSelectedMedia(_that.localPath);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loadFeedbackList,required TResult Function( String id)  loadFeedbackById,required TResult Function( Feedback feedback)  saveFeedback,required TResult Function()  exportFeedbacks,required TResult Function()  pickImages,required TResult Function()  pickVideo,required TResult Function( String localPath)  removeSelectedMedia,}) {final _that = this;
switch (_that) {
case LoadFeedbackList():
return loadFeedbackList();case LoadFeedbackById():
return loadFeedbackById(_that.id);case SaveFeedback():
return saveFeedback(_that.feedback);case ExportFeedbacks():
return exportFeedbacks();case PickImages():
return pickImages();case PickVideo():
return pickVideo();case RemoveSelectedMedia():
return removeSelectedMedia(_that.localPath);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loadFeedbackList,TResult? Function( String id)?  loadFeedbackById,TResult? Function( Feedback feedback)?  saveFeedback,TResult? Function()?  exportFeedbacks,TResult? Function()?  pickImages,TResult? Function()?  pickVideo,TResult? Function( String localPath)?  removeSelectedMedia,}) {final _that = this;
switch (_that) {
case LoadFeedbackList() when loadFeedbackList != null:
return loadFeedbackList();case LoadFeedbackById() when loadFeedbackById != null:
return loadFeedbackById(_that.id);case SaveFeedback() when saveFeedback != null:
return saveFeedback(_that.feedback);case ExportFeedbacks() when exportFeedbacks != null:
return exportFeedbacks();case PickImages() when pickImages != null:
return pickImages();case PickVideo() when pickVideo != null:
return pickVideo();case RemoveSelectedMedia() when removeSelectedMedia != null:
return removeSelectedMedia(_that.localPath);case _:
  return null;

}
}

}

/// @nodoc


class LoadFeedbackList implements FeedbackEvent {
  const LoadFeedbackList();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadFeedbackList);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'FeedbackEvent.loadFeedbackList()';
}


}




/// @nodoc


class LoadFeedbackById implements FeedbackEvent {
  const LoadFeedbackById({required this.id});
  

 final  String id;

/// Create a copy of FeedbackEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoadFeedbackByIdCopyWith<LoadFeedbackById> get copyWith => _$LoadFeedbackByIdCopyWithImpl<LoadFeedbackById>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadFeedbackById&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode => Object.hash(runtimeType,id);

@override
String toString() {
  return 'FeedbackEvent.loadFeedbackById(id: $id)';
}


}

/// @nodoc
abstract mixin class $LoadFeedbackByIdCopyWith<$Res> implements $FeedbackEventCopyWith<$Res> {
  factory $LoadFeedbackByIdCopyWith(LoadFeedbackById value, $Res Function(LoadFeedbackById) _then) = _$LoadFeedbackByIdCopyWithImpl;
@useResult
$Res call({
 String id
});




}
/// @nodoc
class _$LoadFeedbackByIdCopyWithImpl<$Res>
    implements $LoadFeedbackByIdCopyWith<$Res> {
  _$LoadFeedbackByIdCopyWithImpl(this._self, this._then);

  final LoadFeedbackById _self;
  final $Res Function(LoadFeedbackById) _then;

/// Create a copy of FeedbackEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(LoadFeedbackById(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class SaveFeedback implements FeedbackEvent {
  const SaveFeedback({required this.feedback});
  

 final  Feedback feedback;

/// Create a copy of FeedbackEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SaveFeedbackCopyWith<SaveFeedback> get copyWith => _$SaveFeedbackCopyWithImpl<SaveFeedback>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SaveFeedback&&(identical(other.feedback, feedback) || other.feedback == feedback));
}


@override
int get hashCode => Object.hash(runtimeType,feedback);

@override
String toString() {
  return 'FeedbackEvent.saveFeedback(feedback: $feedback)';
}


}

/// @nodoc
abstract mixin class $SaveFeedbackCopyWith<$Res> implements $FeedbackEventCopyWith<$Res> {
  factory $SaveFeedbackCopyWith(SaveFeedback value, $Res Function(SaveFeedback) _then) = _$SaveFeedbackCopyWithImpl;
@useResult
$Res call({
 Feedback feedback
});


$FeedbackCopyWith<$Res> get feedback;

}
/// @nodoc
class _$SaveFeedbackCopyWithImpl<$Res>
    implements $SaveFeedbackCopyWith<$Res> {
  _$SaveFeedbackCopyWithImpl(this._self, this._then);

  final SaveFeedback _self;
  final $Res Function(SaveFeedback) _then;

/// Create a copy of FeedbackEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? feedback = null,}) {
  return _then(SaveFeedback(
feedback: null == feedback ? _self.feedback : feedback // ignore: cast_nullable_to_non_nullable
as Feedback,
  ));
}

/// Create a copy of FeedbackEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FeedbackCopyWith<$Res> get feedback {
  
  return $FeedbackCopyWith<$Res>(_self.feedback, (value) {
    return _then(_self.copyWith(feedback: value));
  });
}
}

/// @nodoc


class ExportFeedbacks implements FeedbackEvent {
  const ExportFeedbacks();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExportFeedbacks);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'FeedbackEvent.exportFeedbacks()';
}


}




/// @nodoc


class PickImages implements FeedbackEvent {
  const PickImages();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PickImages);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'FeedbackEvent.pickImages()';
}


}




/// @nodoc


class PickVideo implements FeedbackEvent {
  const PickVideo();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PickVideo);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'FeedbackEvent.pickVideo()';
}


}




/// @nodoc


class RemoveSelectedMedia implements FeedbackEvent {
  const RemoveSelectedMedia({required this.localPath});
  

 final  String localPath;

/// Create a copy of FeedbackEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RemoveSelectedMediaCopyWith<RemoveSelectedMedia> get copyWith => _$RemoveSelectedMediaCopyWithImpl<RemoveSelectedMedia>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RemoveSelectedMedia&&(identical(other.localPath, localPath) || other.localPath == localPath));
}


@override
int get hashCode => Object.hash(runtimeType,localPath);

@override
String toString() {
  return 'FeedbackEvent.removeSelectedMedia(localPath: $localPath)';
}


}

/// @nodoc
abstract mixin class $RemoveSelectedMediaCopyWith<$Res> implements $FeedbackEventCopyWith<$Res> {
  factory $RemoveSelectedMediaCopyWith(RemoveSelectedMedia value, $Res Function(RemoveSelectedMedia) _then) = _$RemoveSelectedMediaCopyWithImpl;
@useResult
$Res call({
 String localPath
});




}
/// @nodoc
class _$RemoveSelectedMediaCopyWithImpl<$Res>
    implements $RemoveSelectedMediaCopyWith<$Res> {
  _$RemoveSelectedMediaCopyWithImpl(this._self, this._then);

  final RemoveSelectedMedia _self;
  final $Res Function(RemoveSelectedMedia) _then;

/// Create a copy of FeedbackEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? localPath = null,}) {
  return _then(RemoveSelectedMedia(
localPath: null == localPath ? _self.localPath : localPath // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
