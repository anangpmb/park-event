import 'package:park_navigate/domain/models/profile_menu.dart';
import 'package:park_navigate/domain/models/user/user.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_menu_state.freezed.dart';

part 'profile_menu_state.g.dart';

@freezed
abstract class ProfileMenuState with _$ProfileMenuState {
  const factory ProfileMenuState({
    required User user,
    required bool isAnimationComplete,
    required List<ProfileMenu> profileMenus,
  }) = _ProfileMenuState;

  factory ProfileMenuState.fromJson(Map<String, Object?> json) =>
      _$ProfileMenuStateFromJson(json);
}
