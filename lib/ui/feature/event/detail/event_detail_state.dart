import 'package:freezed_annotation/freezed_annotation.dart';

part 'event_detail_state.freezed.dart';

part 'event_detail_state.g.dart';

@freezed
abstract class EventDetailState with _$EventDetailState {
  const factory EventDetailState(
      {required bool isCollapse, required int selectedTab}) = _EventDetailState;

  factory EventDetailState.fromJson(Map<String, Object?> json) =>
      _$EventDetailStateFromJson(json);
}
