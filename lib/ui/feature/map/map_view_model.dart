import 'dart:async';
import 'dart:math';

import 'package:flutter_compass/flutter_compass.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:park_navigate/config/core/base_cubit.dart';
import 'package:park_navigate/data/services/location/navigation_service.dart';
import 'package:park_navigate/domain/models/event/event.dart';
import 'package:park_navigate/ui/feature/map/map_state.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';
import 'package:url_launcher/url_launcher.dart';

class MapViewModel extends BaseCubit<MapState> {
  MapViewModel() {
    load();
    mapController.mapEventStream.listen((event) {
      if (event.source == MapEventSource.dragEnd) {
        uiState = uiState.copyWith(isShowOptions: true);
        emitSuccess(uiState);
      } else if (event.source == MapEventSource.onDrag) {
        uiState = uiState.copyWith(isShowOptions: false);
        emitSuccess(uiState);
      }
    });
    _startListeningLocation();
  }

  MapController mapController = MapController();
  StreamSubscription<Position>? _positionSub;
  StreamSubscription<CompassEvent>? _compassSub;

  // Call when screen becomes visible
  Future<void> onAppear() async {
    await load();
    await _resumeLocation();
  }

  // Call when screen goes away
  Future<void> onDisappear() async {
    await _pauseLocation();
  }

  Future<void> _resumeLocation() async {
    await _startListeningLocation();
  }

  Future<void> _pauseLocation() async {
    _positionSub?.pause();
  }

  MapState uiState = MapState(
    routePoints: [],
    isLoading: true,
    routeInfo: '',
    isShowOptions: true,
    isAutoFollow: false,
    bearing: 0,
  );
  final NavigationService _navigationService = NavigationService();

  Future<void> load() async {
    try {
      uiState = uiState.copyWith(
        routePoints: [],
        isLoading: true,
        routeInfo: "",
        event: Event.Events.first,
      );
      emitSuccess(uiState);
    } catch (error) {
      emitError(error.toString());
    }
  }

  Future<void> _startListeningLocation() async {
    // ensure permissions
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      emitError("Location services are disabled");
      return;
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        emitError("Location permissions are denied");
        return;
      }
    }

    // subscribe to realtime updates
    final settings = const LocationSettings(
      accuracy: LocationAccuracy.best,
      distanceFilter: 10, // meters before new event triggers
    );

    _positionSub?.cancel();
    _positionSub = Geolocator.getPositionStream(locationSettings: settings)
        .listen((pos) {
          LatLng position = LatLng(pos.latitude, pos.longitude);
          if (uiState.isAutoFollow && uiState.userLocation != null) {
            mapController.move(
              uiState.userLocation!,
              22,
            ); // keep camera on user
          }
          _handleNewPosition(position);
        });

    _compassSub = FlutterCompass.events!.listen((e) {
      uiState = uiState.copyWith(bearing: e.heading ?? 0);
      if (uiState.isAutoFollow) {
        // mapController.rotate(-_bearing * (3.1415926535 / 180.0)); // radians, negative to align
        mapController.rotate(-uiState.bearing); // radians, negative to align
      }
    });

    if (uiState.userLocation != null) {
      _handleNewPosition(uiState.userLocation!);
    }
  }

  Future<void> _handleNewPosition(LatLng position) async {
    // Update UI state with new user location
    uiState = uiState.copyWith(userLocation: position, isLoading: false);
    emitSuccess(uiState);

    // build waypoints
    final List<LatLng> waypoints = [
      uiState.userLocation!,
      uiState.event!.location,
    ];

    getOptimizedRoute(waypoints);
  }

  Future<void> getOptimizedRoute(List<LatLng> waypoints) async {
    // recalc route
    List<LatLng> optimizedRoute = await _navigationService.getOptimizedRoute(
      waypoints,
    );

    // final coords = optimizedRoute
    //     .map((p) => '${p.longitude},${p.latitude}')
    //     .join(';');
    //
    // List<LatLng> finalRoute = await _navigationService.getOSRMTrip(coords);
    double distance = _calculateDistance(optimizedRoute);

    uiState = uiState.copyWith(
      routePoints: optimizedRoute,
      routeInfo:
          "Distance: ${distance.toStringAsFixed(1)} km\nEstimated time: ${(distance / 40 * 60).toInt()} minutes",
    );
    emitSuccess(uiState);
  }

  Future<void> _getUserLocation() async {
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

      final List<LatLng> waypoints = [
        uiState.userLocation!,
        uiState.event!.location,
      ];
      // _calculateRoute(uiState.event);
      final optimizedRoute = await _navigationService.getOptimizedRoute(
        waypoints,
      );

      double distance = _calculateDistance(optimizedRoute);
      uiState = uiState.copyWith(
        routePoints: optimizedRoute,
        routeInfo:
            "Distance: ${distance.toStringAsFixed(1)} km\nEstimated time: ${(distance / 40 * 60).toInt()} minutes",
      );
      emitSuccess(uiState);
    } catch (e) {
      uiState = uiState.copyWith(
        userLocation: LatLng(-6.2088, 106.8456),
        isLoading: false,
      );
      emitSuccess(uiState);

      _calculateRoute(uiState.event);
    }
  }

  void _calculateRoute(Event? event) {
    if (uiState.userLocation == null || uiState.event == null) return;

    // Simple Dijkstra-like algorithm simulation
    // In real app, you would use actual road network data
    List<LatLng> route = _dijkstraRoute(uiState.userLocation!, event!.location);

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

  void selectEvent(Event event) {
    uiState = uiState.copyWith(event: event);
    emitSuccess(uiState);

    // build waypoints
    final List<LatLng> waypoints = [
      uiState.userLocation!,
      uiState.event!.location,
    ];

    mapController.fitCamera(
      CameraFit.coordinates(coordinates: waypoints, maxZoom: 14),
    );

    getOptimizedRoute(waypoints);
  }

  Future<void> navigateToGoogleMaps(double destLat, double destLng) async {
    if (!uiState.isAutoFollow) {
      uiState = uiState.copyWith(isAutoFollow: true);
      emitSuccess(uiState);
      if (uiState.userLocation != null) {
        mapController.move(uiState.userLocation!, 22);
      }
    } else {
      uiState = uiState.copyWith(isAutoFollow: false);
      emitSuccess(uiState);
      if (uiState.userLocation != null && uiState.event != null) {
        mapController.moveAndRotate(uiState.userLocation!, 14, 0);
        // mapController.fitCamera(CameraFit.coordinates(coordinates: [uiState.userLocation!, uiState.event!.location]));
      }
    }
    // final Uri googleMapsUrl = Uri.parse(
    //   'google.navigation:q=$destLat,$destLng&mode=d',
    // );
    //
    // if (await canLaunchUrl(googleMapsUrl)) {
    //   await launchUrl(googleMapsUrl, mode: LaunchMode.externalApplication);
    // } else {
    //   final Uri googleUrl = Uri.parse(
    //     'https://www.google.com/maps/search/?api=1&query=$destLat,$destLng',
    //   );
    //   if (await canLaunchUrl(googleUrl)) {
    //     await launchUrl(googleUrl, mode: LaunchMode.externalApplication);
    //   } else {
    //     throw 'Could not launch $googleUrl';
    //   }
    // }
  }

  @override
  Future<void> close() {
    _positionSub?.cancel();
    _compassSub?.cancel();
    return super.close();
  }
}
