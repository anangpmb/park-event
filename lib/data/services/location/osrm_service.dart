import 'dart:convert';

import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'package:latlong2/latlong.dart';
import 'package:park_navigate/domain/models/navigation/osrm_route.dart';

class OSRMService {
  static const String baseUrl = 'https://router.project-osrm.org';

  Future<List<OsrmRoute>> getRoutes(LatLng start, LatLng end) async {
    List<OsrmRoute> routes = [];

    try {
      // Get multiple route alternatives using different profiles
      List<String> profiles = ['driving', 'cycling', 'walking'];

      for (String profile in profiles) {
        try {
          OsrmRoute? route = await _getRouteForProfile(start, end, profile);
          if (route != null) {
            routes.add(route);
          }
        } catch (e) {
          print('Error getting route for $profile: $e');
        }
      }

      // Get alternative driving routes
      List<OsrmRoute> alternativeRoutes = await _getAlternativeRoutes(start, end);
      routes.addAll(alternativeRoutes);

    } catch (e) {
      print('Error in getRoutes: $e');
      // Fallback to simple route if OSRM fails
      routes.add(_createFallbackRoute(start, end));
    }

    return routes;
  }

  Future<OsrmRoute?> _getRouteForProfile(LatLng start, LatLng end, String profile) async {
    String url = '$baseUrl/route/v1/$profile/${start.longitude},${start.latitude};${end.longitude},${end.latitude}?overview=full&geometries=polyline&steps=true';

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      if (data['routes'] != null && data['routes'].isNotEmpty) {
        return OsrmRoute.fromJson(data, profile);
      }
    }
    return null;
  }

  Future<List<OsrmRoute>> _getAlternativeRoutes(LatLng start, LatLng end) async {
    List<OsrmRoute> alternatives = [];

    try {
      // Request multiple alternative routes
      String url = '$baseUrl/route/v1/driving/${start.longitude},${start.latitude};${end.longitude},${end.latitude}?overview=full&geometries=polyline&steps=true&alternatives=3';

      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['routes'] != null) {
          for (int i = 0; i < data['routes'].length; i++) {
            try {
              Map<String, dynamic> routeData = {
                'routes': [data['routes'][i]]
              };
              OsrmRoute route = OsrmRoute.fromJson(routeData, "driving_alt_${i + 1}");
              alternatives.add(route);
            } catch (e) {
              print('Error parsing alternative route $i: $e');
            }
          }
        }
      }
    } catch (e) {
      print('Error getting alternative routes: $e');
    }

    return alternatives;
  }

  OsrmRoute _createFallbackRoute(LatLng start, LatLng end) {
    // Create a simple direct route as fallback
    List<LatLng> coordinates = [];
    coordinates.add(start);

    // Add intermediate points for a more realistic route
    double latStep = (end.latitude - start.latitude) / 10;
    double lngStep = (end.longitude - start.longitude) / 10;

    for (int i = 1; i < 10; i++) {
      coordinates.add(LatLng(
        start.latitude + latStep * i,
        start.longitude + lngStep * i,
      ));
    }

    coordinates.add(end);

    double distance = _calculateRouteDistance(coordinates);
    double duration = distance * 60; // Assume 1 km per minute

    return OsrmRoute(
      coordinates: coordinates,
      distance: distance,
      duration: duration,
      routeType: 'fallback',
      instructions: ['Head towards destination', 'Arrive at destination'],
    );
  }

  double _calculateRouteDistance(List<LatLng> coordinates) {
    double totalDistance = 0;
    for (int i = 0; i < coordinates.length - 1; i++) {
      totalDistance += Geolocator.distanceBetween(
        coordinates[i].latitude,
        coordinates[i].longitude,
        coordinates[i + 1].latitude,
        coordinates[i + 1].longitude,
      ) / 1000; // Convert to km
    }
    return totalDistance;
  }
}