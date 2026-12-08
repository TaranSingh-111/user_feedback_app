// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'feedback_media.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$FeedbackMedia {

/// Absolute local device path to the image or video file.
 String get localPath; FeedbackMediaType get type; String? get fileName; String? get mimeType; int? get sizeBytes;
/// Create a copy of FeedbackMedia
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FeedbackMediaCopyWith<FeedbackMedia> get copyWith => _$FeedbackMediaCopyWithImpl<FeedbackMedia>(this as FeedbackMedia, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FeedbackMedia&&(identical(other.localPath, localPath) || other.localPath == localPath)&&(identical(other.type, type) || other.type == type)&&(identical(other.fileName, fileName) || other.fileName == fileName)&&(identical(other.mimeType, mimeType) || other.mimeType == mimeType)&&(identical(other.sizeBytes, sizeBytes) || other.sizeBytes == sizeBytes));
}


@override
int get hashCode => Object.hash(runtimeType,localPath,type,fileName,mimeType,sizeBytes);

@override
String toString() {
  return 'FeedbackMedia(localPath: $localPath, type: $type, fileName: $fileName, mimeType: $mimeType, sizeBytes: $sizeBytes)';
}


}

/// @nodoc
abstract mixin class $FeedbackMediaCopyWith<$Res>  {
  factory $FeedbackMediaCopyWith(FeedbackMedia value, $Res Function(FeedbackMedia) _then) = _$FeedbackMediaCopyWithImpl;
@useResult
$Res call({
 String localPath, FeedbackMediaType type, String? fileName, String? mimeType, int? sizeBytes
});




}
/// @nodoc
class _$FeedbackMediaCopyWithImpl<$Res>
    implements $FeedbackMediaCopyWith<$Res> {
  _$FeedbackMediaCopyWithImpl(this._self, this._then);

  final FeedbackMedia _self;
  final $Res Function(FeedbackMedia) _then;

/// Create a copy of FeedbackMedia
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? localPath = null,Object? type = null,Object? fileName = freezed,Object? mimeType = freezed,Object? sizeBytes = freezed,}) {
  return _then(_self.copyWith(
localPath: null == localPath ? _self.localPath : localPath // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as FeedbackMediaType,fileName: freezed == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String?,mimeType: freezed == mimeType ? _self.mimeType : mimeType // ignore: cast_nullable_to_non_nullable
as String?,sizeBytes: freezed == sizeBytes ? _self.sizeBytes : sizeBytes // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [FeedbackMedia].
extension FeedbackMediaPatterns on FeedbackMedia {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FeedbackMedia value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FeedbackMedia() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FeedbackMedia value)  $default,){
final _that = this;
switch (_that) {
case _FeedbackMedia():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FeedbackMedia value)?  $default,){
final _that = this;
switch (_that) {
case _FeedbackMedia() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String localPath,  FeedbackMediaType type,  String? fileName,  String? mimeType,  int? sizeBytes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FeedbackMedia() when $default != null:
return $default(_that.localPath,_that.type,_that.fileName,_that.mimeType,_that.sizeBytes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String localPath,  FeedbackMediaType type,  String? fileName,  String? mimeType,  int? sizeBytes)  $default,) {final _that = this;
switch (_that) {
case _FeedbackMedia():
return $default(_that.localPath,_that.type,_that.fileName,_that.mimeType,_that.sizeBytes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String localPath,  FeedbackMediaType type,  String? fileName,  String? mimeType,  int? sizeBytes)?  $default,) {final _that = this;
switch (_that) {
case _FeedbackMedia() when $default != null:
return $default(_that.localPath,_that.type,_that.fileName,_that.mimeType,_that.sizeBytes);case _:
  return null;

}
}

}

/// @nodoc


class _FeedbackMedia implements FeedbackMedia {
  const _FeedbackMedia({required this.localPath, required this.type, this.fileName, this.mimeType, this.sizeBytes});
  

/// Absolute local device path to the image or video file.
@override final  String localPath;
@override final  FeedbackMediaType type;
@override final  String? fileName;
@override final  String? mimeType;
@override final  int? sizeBytes;

/// Create a copy of FeedbackMedia
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FeedbackMediaCopyWith<_FeedbackMedia> get copyWith => __$FeedbackMediaCopyWithImpl<_FeedbackMedia>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FeedbackMedia&&(identical(other.localPath, localPath) || other.localPath == localPath)&&(identical(other.type, type) || other.type == type)&&(identical(other.fileName, fileName) || other.fileName == fileName)&&(identical(other.mimeType, mimeType) || other.mimeType == mimeType)&&(identical(other.sizeBytes, sizeBytes) || other.sizeBytes == sizeBytes));
}


@override
int get hashCode => Object.hash(runtimeType,localPath,type,fileName,mimeType,sizeBytes);

@override
String toString() {
  return 'FeedbackMedia(localPath: $localPath, type: $type, fileName: $fileName, mimeType: $mimeType, sizeBytes: $sizeBytes)';
}


}

/// @nodoc
abstract mixin class _$FeedbackMediaCopyWith<$Res> implements $FeedbackMediaCopyWith<$Res> {
  factory _$FeedbackMediaCopyWith(_FeedbackMedia value, $Res Function(_FeedbackMedia) _then) = __$FeedbackMediaCopyWithImpl;
@override @useResult
$Res call({
 String localPath, FeedbackMediaType type, String? fileName, String? mimeType, int? sizeBytes
});




}
/// @nodoc
class __$FeedbackMediaCopyWithImpl<$Res>
    implements _$FeedbackMediaCopyWith<$Res> {
  __$FeedbackMediaCopyWithImpl(this._self, this._then);

  final _FeedbackMedia _self;
  final $Res Function(_FeedbackMedia) _then;

/// Create a copy of FeedbackMedia
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? localPath = null,Object? type = null,Object? fileName = freezed,Object? mimeType = freezed,Object? sizeBytes = freezed,}) {
  return _then(_FeedbackMedia(
localPath: null == localPath ? _self.localPath : localPath // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as FeedbackMediaType,fileName: freezed == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String?,mimeType: freezed == mimeType ? _self.mimeType : mimeType // ignore: cast_nullable_to_non_nullable
as String?,sizeBytes: freezed == sizeBytes ? _self.sizeBytes : sizeBytes // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
