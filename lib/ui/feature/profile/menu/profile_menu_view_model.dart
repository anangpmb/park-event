import 'package:park_navigate/config/core/base_cubit.dart';
import 'package:park_navigate/config/core/base_state.dart';
import 'package:park_navigate/domain/models/profile_menu.dart';
import 'package:park_navigate/domain/models/user/user.dart';
import 'package:park_navigate/ui/feature/profile/menu/profile_menu_state.dart';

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
