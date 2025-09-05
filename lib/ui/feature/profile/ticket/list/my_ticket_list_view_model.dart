import 'package:flutter_mvvm/config/core/base_cubit.dart';
import 'package:flutter_mvvm/ui/feature/profile/ticket/list/my_ticket_list_state.dart';

class MyTicketListViewModel extends BaseCubit<MyTicketListState> {
  MyTicketListViewModel() {
    setSelectedTab(0);
  }

  MyTicketListState uiState = MyTicketListState(selectedTab: 0);

  Future<void> setSelectedTab(int index) async {
    print("selectedTab $index");
    try {
      uiState = uiState.copyWith(selectedTab: index);
      emitSuccess(uiState);
    } catch (error) {
      emitError(error.toString());
    }
  }
}