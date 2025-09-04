import 'package:freezed_annotation/freezed_annotation.dart';

part 'user.freezed.dart';

part 'user.g.dart';

@freezed
abstract class User with _$User {
  // @JsonSerializable(fieldRename: FieldRename.snake) //todo uncomment if you need serializable in snake_case
  factory User({
    required int id,
    required String name,
    required String email,
    String? photo,
    String? gender,
    String? phone,
  }) = _User;

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
}
