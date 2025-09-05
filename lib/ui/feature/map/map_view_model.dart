import 'dart:math';

import 'package:flutter_mvvm/config/core/base_cubit.dart';
import 'package:flutter_mvvm/domain/models/event/event.dart';
import 'package:flutter_mvvm/ui/feature/map/map_state.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';

class MapViewModel extends BaseCubit<MapState> {
  MapViewModel() {
    load();
  }

  MapState uiState = MapState(routePoints: [], isLoading: true, routeInfo: '');

  Future<void> load() async {
    try {
      uiState = uiState.copyWith(
        routePoints: [],
        isLoading: true,
        routeInfo: "",
      );
      emitSuccess(uiState);
    } catch (error) {
      emitError(error.toString());
    }
  }

  Future<void> _getUserLocation(Event event) async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        throw Exception('Location services are disabled');
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          throw Exception('Location permissions are denied');
        }
      }

      Position position = await Geolocator.getCurrentPosition();
      uiState = uiState.copyWith(
        userLocation: LatLng(position.latitude, position.longitude),
        isLoading: false,
      );
      emitSuccess(uiState);

      _calculateRoute(event);
    } catch (e) {
      uiState = uiState.copyWith(
        userLocation: LatLng(-6.2088, 106.8456),
        isLoading: false,
      );
      emitSuccess(uiState);

      _calculateRoute(event);
    }
  }

  void _calculateRoute(Event event) {
    if (uiState.userLocation == null) return;

    // Simple Dijkstra-like algorithm simulation
    // In real app, you would use actual road network data
    List<LatLng> route = _dijkstraRoute(uiState.userLocation!, event.location);

    double distance = _calculateDistance(route);
    uiState = uiState.copyWith(
      routePoints: route,
      routeInfo:
          'Distance: ${distance.toStringAsFixed(1)} km\nEstimated time: ${(distance / 40 * 60).toInt()} minutes',
    );
    emitSuccess(uiState);
  }

  List<LatLng> _dijkstraRoute(LatLng start, LatLng end) {
    // Simplified Dijkstra algorithm simulation
    // In real implementation, you would use actual road network graph
    List<LatLng> route = [];

    // Create waypoints for demonstration
    route.add(start);

    // Add intermediate points to simulate real route
    double latStep = (end.latitude - start.latitude) / 5;
    double lngStep = (end.longitude - start.longitude) / 5;

    for (int i = 1; i < 5; i++) {
      route.add(
        LatLng(start.latitude + latStep * i, start.longitude + lngStep * i),
      );
    }

    route.add(end);
    return route;
  }

  double _calculateDistance(List<LatLng> route) {
    double totalDistance = 0;
    for (int i = 0; i < route.length - 1; i++) {
      totalDistance += _distanceBetween(route[i], route[i + 1]);
    }
    return totalDistance;
  }

  double _distanceBetween(LatLng point1, LatLng point2) {
    const double earthRadius = 6371; // km

    double dLat = (point2.latitude - point1.latitude) * pi / 180;
    double dLng = (point2.longitude - point1.longitude) * pi / 180;

    double a =
        sin(dLat / 2) * sin(dLat / 2) +
        cos(point1.latitude * pi / 180) *
            cos(point2.latitude * pi / 180) *
            sin(dLng / 2) *
            sin(dLng / 2);

    double c = 2 * atan2(sqrt(a), sqrt(1 - a));
    return earthRadius * c;
  }
}
