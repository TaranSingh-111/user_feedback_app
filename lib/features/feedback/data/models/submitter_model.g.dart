// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'submitter_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SubmitterModel _$SubmitterModelFromJson(Map<String, dynamic> json) =>
    _SubmitterModel(
      name: json['name'] as String,
      email: json['email'] as String,
      contact: json['contact'] as String,
    );

Map<String, dynamic> _$SubmitterModelToJson(_SubmitterModel instance) =>
    <String, dynamic>{
      'name': instance.name,
      'email': instance.email,
      'contact': instance.contact,
    };
