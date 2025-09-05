import 'package:freezed_annotation/freezed_annotation.dart';

part 'my_ticket_list_state.freezed.dart';

part 'my_ticket_list_state.g.dart';

@freezed
abstract class MyTicketListState with _$MyTicketListState {
  const factory MyTicketListState({
    required int selectedTab,
  }) = _MyTicketListState;

  factory MyTicketListState.fromJson(Map<String, Object?> json) => _$MyTicketListStateFromJson(json);
}