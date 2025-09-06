import 'package:park_navigate/ui/feature/event/detail/event_detail_state.dart';

import '../../../../config/core/base_cubit.dart';

class EventDetailViewModel extends BaseCubit<EventDetailState> {
  EventDetailViewModel()  {
    load();
  }

  void load() {
    setIsCollapse(false);
    setSelectedTab(0);
  }

  EventDetailState uiState =
      EventDetailState(isCollapse: false, selectedTab: 0);

  Future<void> setIsCollapse(bool isCollapse) async {
    try {
      uiState = uiState.copyWith(isCollapse: isCollapse);
      emitSuccess(uiState);
    } catch (error) {
      emitError(error.toString());
    }
  }

  Future<void> setSelectedTab(int index) async {
    try {
      uiState = uiState.copyWith(selectedTab: index);
      emitSuccess(uiState);
    } catch (error) {
      emitError(error.toString());
    }
  }
}
