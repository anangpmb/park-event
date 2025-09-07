import 'dart:io';

import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:latlong2/latlong.dart';

part 'add_event_state.freezed.dart';
part 'add_event_state.g.dart';

@freezed
abstract class AddEventState with _$AddEventState {
  const factory AddEventState({
    String? selectedImage,
    DateTime? selectedDate,
    DateTime? startTime,
    DateTime? endTime,
    LatLng? selectedLocation,
    String? selectedLocationName,

  }) = _AddEventState;

  factory AddEventState.fromJson(Map<String, Object?> json) =>
      _$AddEventStateFromJson(json);
}