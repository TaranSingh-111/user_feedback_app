import 'package:freezed_annotation/freezed_annotation.dart';

part 'submitter.freezed.dart';

@freezed
abstract class Submitter with _$Submitter {
  const factory Submitter({
    required String name,
    required String email,
    required String contact,
}) = _Submitter;
}