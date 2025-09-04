import 'package:flutter_mvvm/config/core/base_cubit.dart';
import 'package:flutter_mvvm/config/core/base_state.dart';
import 'package:flutter_mvvm/domain/models/profile_menu.dart';
import 'package:flutter_mvvm/domain/models/user/user.dart';
import 'package:flutter_mvvm/ui/feature/profile/menu/profile_menu_state.dart';

class ProfileMenuViewModel extends BaseCubit<ProfileMenuState> {
  ProfileMenuViewModel() {}

  ProfileMenuState uiState = ProfileMenuState(
    user: User(id: 1, name: "John Doe", email: "john.doe@gmail.com"),
    isAnimationComplete: false,
    profileMenus: ProfileMenu.menus,
  );

  Future<void> load() async {
    try {
      uiState = uiState.copyWith();
      emitSuccess(uiState);
    } catch (error) {
      emitError(error.toString());
    }
  }

  void _completeAnimation() {
    uiState = uiState.copyWith(isAnimationComplete: true);
    emitSuccess(uiState);
  }
}
