// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'submitter_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SubmitterModel {

 String get name; String get email; String get contact;
/// Create a copy of SubmitterModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SubmitterModelCopyWith<SubmitterModel> get copyWith => _$SubmitterModelCopyWithImpl<SubmitterModel>(this as SubmitterModel, _$identity);

  /// Serializes this SubmitterModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SubmitterModel&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email)&&(identical(other.contact, contact) || other.contact == contact));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,email,contact);

@override
String toString() {
  return 'SubmitterModel(name: $name, email: $email, contact: $contact)';
}


}

/// @nodoc
abstract mixin class $SubmitterModelCopyWith<$Res>  {
  factory $SubmitterModelCopyWith(SubmitterModel value, $Res Function(SubmitterModel) _then) = _$SubmitterModelCopyWithImpl;
@useResult
$Res call({
 String name, String email, String contact
});




}
/// @nodoc
class _$SubmitterModelCopyWithImpl<$Res>
    implements $SubmitterModelCopyWith<$Res> {
  _$SubmitterModelCopyWithImpl(this._self, this._then);

  final SubmitterModel _self;
  final $Res Function(SubmitterModel) _then;

/// Create a copy of SubmitterModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? email = null,Object? contact = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,contact: null == contact ? _self.contact : contact // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SubmitterModel].
extension SubmitterModelPatterns on SubmitterModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SubmitterModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SubmitterModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SubmitterModel value)  $default,){
final _that = this;
switch (_that) {
case _SubmitterModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SubmitterModel value)?  $default,){
final _that = this;
switch (_that) {
case _SubmitterModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String email,  String contact)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SubmitterModel() when $default != null:
return $default(_that.name,_that.email,_that.contact);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String email,  String contact)  $default,) {final _that = this;
switch (_that) {
case _SubmitterModel():
return $default(_that.name,_that.email,_that.contact);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String email,  String contact)?  $default,) {final _that = this;
switch (_that) {
case _SubmitterModel() when $default != null:
return $default(_that.name,_that.email,_that.contact);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SubmitterModel implements SubmitterModel {
  const _SubmitterModel({required this.name, required this.email, required this.contact});
  factory _SubmitterModel.fromJson(Map<String, dynamic> json) => _$SubmitterModelFromJson(json);

@override final  String name;
@override final  String email;
@override final  String contact;

/// Create a copy of SubmitterModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SubmitterModelCopyWith<_SubmitterModel> get copyWith => __$SubmitterModelCopyWithImpl<_SubmitterModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SubmitterModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SubmitterModel&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email)&&(identical(other.contact, contact) || other.contact == contact));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,email,contact);

@override
String toString() {
  return 'SubmitterModel(name: $name, email: $email, contact: $contact)';
}


}

/// @nodoc
abstract mixin class _$SubmitterModelCopyWith<$Res> implements $SubmitterModelCopyWith<$Res> {
  factory _$SubmitterModelCopyWith(_SubmitterModel value, $Res Function(_SubmitterModel) _then) = __$SubmitterModelCopyWithImpl;
@override @useResult
$Res call({
 String name, String email, String contact
});




}
/// @nodoc
class __$SubmitterModelCopyWithImpl<$Res>
    implements _$SubmitterModelCopyWith<$Res> {
  __$SubmitterModelCopyWithImpl(this._self, this._then);

  final _SubmitterModel _self;
  final $Res Function(_SubmitterModel) _then;

/// Create a copy of SubmitterModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? email = null,Object? contact = null,}) {
  return _then(_SubmitterModel(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,contact: null == contact ? _self.contact : contact // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
