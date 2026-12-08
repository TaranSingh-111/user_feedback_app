// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'submitter.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Submitter {

 String get name; String get email; String get contact;
/// Create a copy of Submitter
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SubmitterCopyWith<Submitter> get copyWith => _$SubmitterCopyWithImpl<Submitter>(this as Submitter, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Submitter&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email)&&(identical(other.contact, contact) || other.contact == contact));
}


@override
int get hashCode => Object.hash(runtimeType,name,email,contact);

@override
String toString() {
  return 'Submitter(name: $name, email: $email, contact: $contact)';
}


}

/// @nodoc
abstract mixin class $SubmitterCopyWith<$Res>  {
  factory $SubmitterCopyWith(Submitter value, $Res Function(Submitter) _then) = _$SubmitterCopyWithImpl;
@useResult
$Res call({
 String name, String email, String contact
});




}
/// @nodoc
class _$SubmitterCopyWithImpl<$Res>
    implements $SubmitterCopyWith<$Res> {
  _$SubmitterCopyWithImpl(this._self, this._then);

  final Submitter _self;
  final $Res Function(Submitter) _then;

/// Create a copy of Submitter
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


/// Adds pattern-matching-related methods to [Submitter].
extension SubmitterPatterns on Submitter {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Submitter value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Submitter() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Submitter value)  $default,){
final _that = this;
switch (_that) {
case _Submitter():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Submitter value)?  $default,){
final _that = this;
switch (_that) {
case _Submitter() when $default != null:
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
case _Submitter() when $default != null:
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
case _Submitter():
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
case _Submitter() when $default != null:
return $default(_that.name,_that.email,_that.contact);case _:
  return null;

}
}

}

/// @nodoc


class _Submitter implements Submitter {
  const _Submitter({required this.name, required this.email, required this.contact});
  

@override final  String name;
@override final  String email;
@override final  String contact;

/// Create a copy of Submitter
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SubmitterCopyWith<_Submitter> get copyWith => __$SubmitterCopyWithImpl<_Submitter>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Submitter&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email)&&(identical(other.contact, contact) || other.contact == contact));
}


@override
int get hashCode => Object.hash(runtimeType,name,email,contact);

@override
String toString() {
  return 'Submitter(name: $name, email: $email, contact: $contact)';
}


}

/// @nodoc
abstract mixin class _$SubmitterCopyWith<$Res> implements $SubmitterCopyWith<$Res> {
  factory _$SubmitterCopyWith(_Submitter value, $Res Function(_Submitter) _then) = __$SubmitterCopyWithImpl;
@override @useResult
$Res call({
 String name, String email, String contact
});




}
/// @nodoc
class __$SubmitterCopyWithImpl<$Res>
    implements _$SubmitterCopyWith<$Res> {
  __$SubmitterCopyWithImpl(this._self, this._then);

  final _Submitter _self;
  final $Res Function(_Submitter) _then;

/// Create a copy of Submitter
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? email = null,Object? contact = null,}) {
  return _then(_Submitter(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,contact: null == contact ? _self.contact : contact // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
