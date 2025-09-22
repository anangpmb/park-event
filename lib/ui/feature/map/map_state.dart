import 'package:park_navigate/domain/models/event/event.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:latlong2/latlong.dart';

part 'map_state.freezed.dart';

part 'map_state.g.dart';

@freezed
abstract class MapState with _$MapState {
  const factory MapState({
    LatLng? userLocation,
    required List<LatLng> routePoints,
    required bool isLoading,
    required bool isShowOptions,
    required String routeInfo,
    required bool isAutoFollow,
    required double bearing,
    Event? event,
  }) = _MapState;

  factory MapState.fromJson(Map<String, Object?> json) =>
      _$MapStateFromJson(json);
}
