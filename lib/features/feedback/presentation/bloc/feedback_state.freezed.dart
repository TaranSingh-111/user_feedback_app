// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'feedback_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$FeedbackState {

 LoadStatus get listStatus; LoadStatus get detailStatus; OperationStatus get operationStatus; OperationStatus get mediaStatus; List<Feedback> get feedbacks; List<FeedbackMedia> get selectedMedia; Feedback? get selectedFeedback; String? get listErrorMessage; String? get detailErrorMessage; String? get operationErrorMessage; String? get mediaErrorMessage; String? get successMessage;
/// Create a copy of FeedbackState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FeedbackStateCopyWith<FeedbackState> get copyWith => _$FeedbackStateCopyWithImpl<FeedbackState>(this as FeedbackState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FeedbackState&&(identical(other.listStatus, listStatus) || other.listStatus == listStatus)&&(identical(other.detailStatus, detailStatus) || other.detailStatus == detailStatus)&&(identical(other.operationStatus, operationStatus) || other.operationStatus == operationStatus)&&(identical(other.mediaStatus, mediaStatus) || other.mediaStatus == mediaStatus)&&const DeepCollectionEquality().equals(other.feedbacks, feedbacks)&&const DeepCollectionEquality().equals(other.selectedMedia, selectedMedia)&&(identical(other.selectedFeedback, selectedFeedback) || other.selectedFeedback == selectedFeedback)&&(identical(other.listErrorMessage, listErrorMessage) || other.listErrorMessage == listErrorMessage)&&(identical(other.detailErrorMessage, detailErrorMessage) || other.detailErrorMessage == detailErrorMessage)&&(identical(other.operationErrorMessage, operationErrorMessage) || other.operationErrorMessage == operationErrorMessage)&&(identical(other.mediaErrorMessage, mediaErrorMessage) || other.mediaErrorMessage == mediaErrorMessage)&&(identical(other.successMessage, successMessage) || other.successMessage == successMessage));
}


@override
int get hashCode => Object.hash(runtimeType,listStatus,detailStatus,operationStatus,mediaStatus,const DeepCollectionEquality().hash(feedbacks),const DeepCollectionEquality().hash(selectedMedia),selectedFeedback,listErrorMessage,detailErrorMessage,operationErrorMessage,mediaErrorMessage,successMessage);

@override
String toString() {
  return 'FeedbackState(listStatus: $listStatus, detailStatus: $detailStatus, operationStatus: $operationStatus, mediaStatus: $mediaStatus, feedbacks: $feedbacks, selectedMedia: $selectedMedia, selectedFeedback: $selectedFeedback, listErrorMessage: $listErrorMessage, detailErrorMessage: $detailErrorMessage, operationErrorMessage: $operationErrorMessage, mediaErrorMessage: $mediaErrorMessage, successMessage: $successMessage)';
}


}

/// @nodoc
abstract mixin class $FeedbackStateCopyWith<$Res>  {
  factory $FeedbackStateCopyWith(FeedbackState value, $Res Function(FeedbackState) _then) = _$FeedbackStateCopyWithImpl;
@useResult
$Res call({
 LoadStatus listStatus, LoadStatus detailStatus, OperationStatus operationStatus, OperationStatus mediaStatus, List<Feedback> feedbacks, List<FeedbackMedia> selectedMedia, Feedback? selectedFeedback, String? listErrorMessage, String? detailErrorMessage, String? operationErrorMessage, String? mediaErrorMessage, String? successMessage
});


$FeedbackCopyWith<$Res>? get selectedFeedback;

}
/// @nodoc
class _$FeedbackStateCopyWithImpl<$Res>
    implements $FeedbackStateCopyWith<$Res> {
  _$FeedbackStateCopyWithImpl(this._self, this._then);

  final FeedbackState _self;
  final $Res Function(FeedbackState) _then;

/// Create a copy of FeedbackState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? listStatus = null,Object? detailStatus = null,Object? operationStatus = null,Object? mediaStatus = null,Object? feedbacks = null,Object? selectedMedia = null,Object? selectedFeedback = freezed,Object? listErrorMessage = freezed,Object? detailErrorMessage = freezed,Object? operationErrorMessage = freezed,Object? mediaErrorMessage = freezed,Object? successMessage = freezed,}) {
  return _then(_self.copyWith(
listStatus: null == listStatus ? _self.listStatus : listStatus // ignore: cast_nullable_to_non_nullable
as LoadStatus,detailStatus: null == detailStatus ? _self.detailStatus : detailStatus // ignore: cast_nullable_to_non_nullable
as LoadStatus,operationStatus: null == operationStatus ? _self.operationStatus : operationStatus // ignore: cast_nullable_to_non_nullable
as OperationStatus,mediaStatus: null == mediaStatus ? _self.mediaStatus : mediaStatus // ignore: cast_nullable_to_non_nullable
as OperationStatus,feedbacks: null == feedbacks ? _self.feedbacks : feedbacks // ignore: cast_nullable_to_non_nullable
as List<Feedback>,selectedMedia: null == selectedMedia ? _self.selectedMedia : selectedMedia // ignore: cast_nullable_to_non_nullable
as List<FeedbackMedia>,selectedFeedback: freezed == selectedFeedback ? _self.selectedFeedback : selectedFeedback // ignore: cast_nullable_to_non_nullable
as Feedback?,listErrorMessage: freezed == listErrorMessage ? _self.listErrorMessage : listErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,detailErrorMessage: freezed == detailErrorMessage ? _self.detailErrorMessage : detailErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,operationErrorMessage: freezed == operationErrorMessage ? _self.operationErrorMessage : operationErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,mediaErrorMessage: freezed == mediaErrorMessage ? _self.mediaErrorMessage : mediaErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,successMessage: freezed == successMessage ? _self.successMessage : successMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of FeedbackState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FeedbackCopyWith<$Res>? get selectedFeedback {
    if (_self.selectedFeedback == null) {
    return null;
  }

  return $FeedbackCopyWith<$Res>(_self.selectedFeedback!, (value) {
    return _then(_self.copyWith(selectedFeedback: value));
  });
}
}


/// Adds pattern-matching-related methods to [FeedbackState].
extension FeedbackStatePatterns on FeedbackState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FeedbackState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FeedbackState() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FeedbackState value)  $default,){
final _that = this;
switch (_that) {
case _FeedbackState():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FeedbackState value)?  $default,){
final _that = this;
switch (_that) {
case _FeedbackState() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( LoadStatus listStatus,  LoadStatus detailStatus,  OperationStatus operationStatus,  OperationStatus mediaStatus,  List<Feedback> feedbacks,  List<FeedbackMedia> selectedMedia,  Feedback? selectedFeedback,  String? listErrorMessage,  String? detailErrorMessage,  String? operationErrorMessage,  String? mediaErrorMessage,  String? successMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FeedbackState() when $default != null:
return $default(_that.listStatus,_that.detailStatus,_that.operationStatus,_that.mediaStatus,_that.feedbacks,_that.selectedMedia,_that.selectedFeedback,_that.listErrorMessage,_that.detailErrorMessage,_that.operationErrorMessage,_that.mediaErrorMessage,_that.successMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( LoadStatus listStatus,  LoadStatus detailStatus,  OperationStatus operationStatus,  OperationStatus mediaStatus,  List<Feedback> feedbacks,  List<FeedbackMedia> selectedMedia,  Feedback? selectedFeedback,  String? listErrorMessage,  String? detailErrorMessage,  String? operationErrorMessage,  String? mediaErrorMessage,  String? successMessage)  $default,) {final _that = this;
switch (_that) {
case _FeedbackState():
return $default(_that.listStatus,_that.detailStatus,_that.operationStatus,_that.mediaStatus,_that.feedbacks,_that.selectedMedia,_that.selectedFeedback,_that.listErrorMessage,_that.detailErrorMessage,_that.operationErrorMessage,_that.mediaErrorMessage,_that.successMessage);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( LoadStatus listStatus,  LoadStatus detailStatus,  OperationStatus operationStatus,  OperationStatus mediaStatus,  List<Feedback> feedbacks,  List<FeedbackMedia> selectedMedia,  Feedback? selectedFeedback,  String? listErrorMessage,  String? detailErrorMessage,  String? operationErrorMessage,  String? mediaErrorMessage,  String? successMessage)?  $default,) {final _that = this;
switch (_that) {
case _FeedbackState() when $default != null:
return $default(_that.listStatus,_that.detailStatus,_that.operationStatus,_that.mediaStatus,_that.feedbacks,_that.selectedMedia,_that.selectedFeedback,_that.listErrorMessage,_that.detailErrorMessage,_that.operationErrorMessage,_that.mediaErrorMessage,_that.successMessage);case _:
  return null;

}
}

}

/// @nodoc


class _FeedbackState implements FeedbackState {
  const _FeedbackState({this.listStatus = LoadStatus.initial, this.detailStatus = LoadStatus.initial, this.operationStatus = OperationStatus.initial, this.mediaStatus = OperationStatus.initial, final  List<Feedback> feedbacks = const [], final  List<FeedbackMedia> selectedMedia = const [], this.selectedFeedback, this.listErrorMessage, this.detailErrorMessage, this.operationErrorMessage, this.mediaErrorMessage, this.successMessage}): _feedbacks = feedbacks,_selectedMedia = selectedMedia;
  

@override@JsonKey() final  LoadStatus listStatus;
@override@JsonKey() final  LoadStatus detailStatus;
@override@JsonKey() final  OperationStatus operationStatus;
@override@JsonKey() final  OperationStatus mediaStatus;
 final  List<Feedback> _feedbacks;
@override@JsonKey() List<Feedback> get feedbacks {
  if (_feedbacks is EqualUnmodifiableListView) return _feedbacks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_feedbacks);
}

 final  List<FeedbackMedia> _selectedMedia;
@override@JsonKey() List<FeedbackMedia> get selectedMedia {
  if (_selectedMedia is EqualUnmodifiableListView) return _selectedMedia;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_selectedMedia);
}

@override final  Feedback? selectedFeedback;
@override final  String? listErrorMessage;
@override final  String? detailErrorMessage;
@override final  String? operationErrorMessage;
@override final  String? mediaErrorMessage;
@override final  String? successMessage;

/// Create a copy of FeedbackState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FeedbackStateCopyWith<_FeedbackState> get copyWith => __$FeedbackStateCopyWithImpl<_FeedbackState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FeedbackState&&(identical(other.listStatus, listStatus) || other.listStatus == listStatus)&&(identical(other.detailStatus, detailStatus) || other.detailStatus == detailStatus)&&(identical(other.operationStatus, operationStatus) || other.operationStatus == operationStatus)&&(identical(other.mediaStatus, mediaStatus) || other.mediaStatus == mediaStatus)&&const DeepCollectionEquality().equals(other._feedbacks, _feedbacks)&&const DeepCollectionEquality().equals(other._selectedMedia, _selectedMedia)&&(identical(other.selectedFeedback, selectedFeedback) || other.selectedFeedback == selectedFeedback)&&(identical(other.listErrorMessage, listErrorMessage) || other.listErrorMessage == listErrorMessage)&&(identical(other.detailErrorMessage, detailErrorMessage) || other.detailErrorMessage == detailErrorMessage)&&(identical(other.operationErrorMessage, operationErrorMessage) || other.operationErrorMessage == operationErrorMessage)&&(identical(other.mediaErrorMessage, mediaErrorMessage) || other.mediaErrorMessage == mediaErrorMessage)&&(identical(other.successMessage, successMessage) || other.successMessage == successMessage));
}


@override
int get hashCode => Object.hash(runtimeType,listStatus,detailStatus,operationStatus,mediaStatus,const DeepCollectionEquality().hash(_feedbacks),const DeepCollectionEquality().hash(_selectedMedia),selectedFeedback,listErrorMessage,detailErrorMessage,operationErrorMessage,mediaErrorMessage,successMessage);

@override
String toString() {
  return 'FeedbackState(listStatus: $listStatus, detailStatus: $detailStatus, operationStatus: $operationStatus, mediaStatus: $mediaStatus, feedbacks: $feedbacks, selectedMedia: $selectedMedia, selectedFeedback: $selectedFeedback, listErrorMessage: $listErrorMessage, detailErrorMessage: $detailErrorMessage, operationErrorMessage: $operationErrorMessage, mediaErrorMessage: $mediaErrorMessage, successMessage: $successMessage)';
}


}

/// @nodoc
abstract mixin class _$FeedbackStateCopyWith<$Res> implements $FeedbackStateCopyWith<$Res> {
  factory _$FeedbackStateCopyWith(_FeedbackState value, $Res Function(_FeedbackState) _then) = __$FeedbackStateCopyWithImpl;
@override @useResult
$Res call({
 LoadStatus listStatus, LoadStatus detailStatus, OperationStatus operationStatus, OperationStatus mediaStatus, List<Feedback> feedbacks, List<FeedbackMedia> selectedMedia, Feedback? selectedFeedback, String? listErrorMessage, String? detailErrorMessage, String? operationErrorMessage, String? mediaErrorMessage, String? successMessage
});


@override $FeedbackCopyWith<$Res>? get selectedFeedback;

}
/// @nodoc
class __$FeedbackStateCopyWithImpl<$Res>
    implements _$FeedbackStateCopyWith<$Res> {
  __$FeedbackStateCopyWithImpl(this._self, this._then);

  final _FeedbackState _self;
  final $Res Function(_FeedbackState) _then;

/// Create a copy of FeedbackState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? listStatus = null,Object? detailStatus = null,Object? operationStatus = null,Object? mediaStatus = null,Object? feedbacks = null,Object? selectedMedia = null,Object? selectedFeedback = freezed,Object? listErrorMessage = freezed,Object? detailErrorMessage = freezed,Object? operationErrorMessage = freezed,Object? mediaErrorMessage = freezed,Object? successMessage = freezed,}) {
  return _then(_FeedbackState(
listStatus: null == listStatus ? _self.listStatus : listStatus // ignore: cast_nullable_to_non_nullable
as LoadStatus,detailStatus: null == detailStatus ? _self.detailStatus : detailStatus // ignore: cast_nullable_to_non_nullable
as LoadStatus,operationStatus: null == operationStatus ? _self.operationStatus : operationStatus // ignore: cast_nullable_to_non_nullable
as OperationStatus,mediaStatus: null == mediaStatus ? _self.mediaStatus : mediaStatus // ignore: cast_nullable_to_non_nullable
as OperationStatus,feedbacks: null == feedbacks ? _self._feedbacks : feedbacks // ignore: cast_nullable_to_non_nullable
as List<Feedback>,selectedMedia: null == selectedMedia ? _self._selectedMedia : selectedMedia // ignore: cast_nullable_to_non_nullable
as List<FeedbackMedia>,selectedFeedback: freezed == selectedFeedback ? _self.selectedFeedback : selectedFeedback // ignore: cast_nullable_to_non_nullable
as Feedback?,listErrorMessage: freezed == listErrorMessage ? _self.listErrorMessage : listErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,detailErrorMessage: freezed == detailErrorMessage ? _self.detailErrorMessage : detailErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,operationErrorMessage: freezed == operationErrorMessage ? _self.operationErrorMessage : operationErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,mediaErrorMessage: freezed == mediaErrorMessage ? _self.mediaErrorMessage : mediaErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,successMessage: freezed == successMessage ? _self.successMessage : successMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of FeedbackState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FeedbackCopyWith<$Res>? get selectedFeedback {
    if (_self.selectedFeedback == null) {
    return null;
  }

  return $FeedbackCopyWith<$Res>(_self.selectedFeedback!, (value) {
    return _then(_self.copyWith(selectedFeedback: value));
  });
}
}

// dart format on
