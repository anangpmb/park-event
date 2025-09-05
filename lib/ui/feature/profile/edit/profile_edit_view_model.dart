import 'package:flutter_mvvm/config/core/base_cubit.dart';
import 'package:flutter_mvvm/ui/feature/profile/edit/profile_edit_state.dart';

class ProfileEditViewModel extends BaseCubit<ProfileEditState> {
  ProfileEditViewModel() {
    load();
  }

  ProfileEditState uiState = ProfileEditState(genders: []);

  void load() {
    final genders = ["Laki-laki", "Perempuan"];
    uiState = uiState.copyWith(genders: genders);
    emitSuccess(uiState);
  }

  Future<void> setGender(String? gender) async {
    try {
      uiState = uiState.copyWith(selectedGender: gender);
      emitSuccess(uiState);
    } catch (error) {
      emitError(error.toString());
    }
  }
}
