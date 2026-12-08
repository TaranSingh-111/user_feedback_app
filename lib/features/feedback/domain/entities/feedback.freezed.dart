// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'feedback.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Feedback {

 String get id; User get user; Submitter get submitter; String get deviceModel; String get issue; String get description; List<FeedbackMedia> get media;
/// Create a copy of Feedback
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FeedbackCopyWith<Feedback> get copyWith => _$FeedbackCopyWithImpl<Feedback>(this as Feedback, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Feedback&&(identical(other.id, id) || other.id == id)&&(identical(other.user, user) || other.user == user)&&(identical(other.submitter, submitter) || other.submitter == submitter)&&(identical(other.deviceModel, deviceModel) || other.deviceModel == deviceModel)&&(identical(other.issue, issue) || other.issue == issue)&&(identical(other.description, description) || other.description == description)&&const DeepCollectionEquality().equals(other.media, media));
}


@override
int get hashCode => Object.hash(runtimeType,id,user,submitter,deviceModel,issue,description,const DeepCollectionEquality().hash(media));

@override
String toString() {
  return 'Feedback(id: $id, user: $user, submitter: $submitter, deviceModel: $deviceModel, issue: $issue, description: $description, media: $media)';
}


}

/// @nodoc
abstract mixin class $FeedbackCopyWith<$Res>  {
  factory $FeedbackCopyWith(Feedback value, $Res Function(Feedback) _then) = _$FeedbackCopyWithImpl;
@useResult
$Res call({
 String id, User user, Submitter submitter, String deviceModel, String issue, String description, List<FeedbackMedia> media
});


$UserCopyWith<$Res> get user;$SubmitterCopyWith<$Res> get submitter;

}
/// @nodoc
class _$FeedbackCopyWithImpl<$Res>
    implements $FeedbackCopyWith<$Res> {
  _$FeedbackCopyWithImpl(this._self, this._then);

  final Feedback _self;
  final $Res Function(Feedback) _then;

/// Create a copy of Feedback
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? user = null,Object? submitter = null,Object? deviceModel = null,Object? issue = null,Object? description = null,Object? media = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as User,submitter: null == submitter ? _self.submitter : submitter // ignore: cast_nullable_to_non_nullable
as Submitter,deviceModel: null == deviceModel ? _self.deviceModel : deviceModel // ignore: cast_nullable_to_non_nullable
as String,issue: null == issue ? _self.issue : issue // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,media: null == media ? _self.media : media // ignore: cast_nullable_to_non_nullable
as List<FeedbackMedia>,
  ));
}
/// Create a copy of Feedback
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserCopyWith<$Res> get user {
  
  return $UserCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}/// Create a copy of Feedback
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SubmitterCopyWith<$Res> get submitter {
  
  return $SubmitterCopyWith<$Res>(_self.submitter, (value) {
    return _then(_self.copyWith(submitter: value));
  });
}
}


/// Adds pattern-matching-related methods to [Feedback].
extension FeedbackPatterns on Feedback {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Feedback value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Feedback() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Feedback value)  $default,){
final _that = this;
switch (_that) {
case _Feedback():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Feedback value)?  $default,){
final _that = this;
switch (_that) {
case _Feedback() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  User user,  Submitter submitter,  String deviceModel,  String issue,  String description,  List<FeedbackMedia> media)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Feedback() when $default != null:
return $default(_that.id,_that.user,_that.submitter,_that.deviceModel,_that.issue,_that.description,_that.media);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  User user,  Submitter submitter,  String deviceModel,  String issue,  String description,  List<FeedbackMedia> media)  $default,) {final _that = this;
switch (_that) {
case _Feedback():
return $default(_that.id,_that.user,_that.submitter,_that.deviceModel,_that.issue,_that.description,_that.media);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  User user,  Submitter submitter,  String deviceModel,  String issue,  String description,  List<FeedbackMedia> media)?  $default,) {final _that = this;
switch (_that) {
case _Feedback() when $default != null:
return $default(_that.id,_that.user,_that.submitter,_that.deviceModel,_that.issue,_that.description,_that.media);case _:
  return null;

}
}

}

/// @nodoc


class _Feedback implements Feedback {
  const _Feedback({required this.id, required this.user, required this.submitter, required this.deviceModel, required this.issue, required this.description, final  List<FeedbackMedia> media = const []}): _media = media;
  

@override final  String id;
@override final  User user;
@override final  Submitter submitter;
@override final  String deviceModel;
@override final  String issue;
@override final  String description;
 final  List<FeedbackMedia> _media;
@override@JsonKey() List<FeedbackMedia> get media {
  if (_media is EqualUnmodifiableListView) return _media;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_media);
}


/// Create a copy of Feedback
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FeedbackCopyWith<_Feedback> get copyWith => __$FeedbackCopyWithImpl<_Feedback>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Feedback&&(identical(other.id, id) || other.id == id)&&(identical(other.user, user) || other.user == user)&&(identical(other.submitter, submitter) || other.submitter == submitter)&&(identical(other.deviceModel, deviceModel) || other.deviceModel == deviceModel)&&(identical(other.issue, issue) || other.issue == issue)&&(identical(other.description, description) || other.description == description)&&const DeepCollectionEquality().equals(other._media, _media));
}


@override
int get hashCode => Object.hash(runtimeType,id,user,submitter,deviceModel,issue,description,const DeepCollectionEquality().hash(_media));

@override
String toString() {
  return 'Feedback(id: $id, user: $user, submitter: $submitter, deviceModel: $deviceModel, issue: $issue, description: $description, media: $media)';
}


}

/// @nodoc
abstract mixin class _$FeedbackCopyWith<$Res> implements $FeedbackCopyWith<$Res> {
  factory _$FeedbackCopyWith(_Feedback value, $Res Function(_Feedback) _then) = __$FeedbackCopyWithImpl;
@override @useResult
$Res call({
 String id, User user, Submitter submitter, String deviceModel, String issue, String description, List<FeedbackMedia> media
});


@override $UserCopyWith<$Res> get user;@override $SubmitterCopyWith<$Res> get submitter;

}
/// @nodoc
class __$FeedbackCopyWithImpl<$Res>
    implements _$FeedbackCopyWith<$Res> {
  __$FeedbackCopyWithImpl(this._self, this._then);

  final _Feedback _self;
  final $Res Function(_Feedback) _then;

/// Create a copy of Feedback
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? user = null,Object? submitter = null,Object? deviceModel = null,Object? issue = null,Object? description = null,Object? media = null,}) {
  return _then(_Feedback(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as User,submitter: null == submitter ? _self.submitter : submitter // ignore: cast_nullable_to_non_nullable
as Submitter,deviceModel: null == deviceModel ? _self.deviceModel : deviceModel // ignore: cast_nullable_to_non_nullable
as String,issue: null == issue ? _self.issue : issue // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,media: null == media ? _self._media : media // ignore: cast_nullable_to_non_nullable
as List<FeedbackMedia>,
  ));
}

/// Create a copy of Feedback
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserCopyWith<$Res> get user {
  
  return $UserCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}/// Create a copy of Feedback
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SubmitterCopyWith<$Res> get submitter {
  
  return $SubmitterCopyWith<$Res>(_self.submitter, (value) {
    return _then(_self.copyWith(submitter: value));
  });
}
}

// dart format on
