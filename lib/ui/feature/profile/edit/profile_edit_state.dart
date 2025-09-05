import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_edit_state.freezed.dart';
part 'profile_edit_state.g.dart';

@freezed
abstract class ProfileEditState with _$ProfileEditState {
  const factory ProfileEditState({
    String? selectedGender,
    required List<String> genders
  }) = _ProfileEditState;

  factory ProfileEditState.fromJson(Map<String, Object?> json) => _$ProfileEditStateFromJson(json);
}