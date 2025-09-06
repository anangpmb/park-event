import 'package:latlong2/latlong.dart';

class OsrmRoute {
  final List<LatLng> coordinates;
  final double distance; // in kilometers
  final double duration; // in seconds
  final String routeType;
  final List<String> instructions;
  final double score; // Dijkstra score for route optimization

  OsrmRoute({
    required this.coordinates,
    required this.distance,
    required this.duration,
    required this.routeType,
    required this.instructions,
    this.score = 0.0,
  });

  factory OsrmRoute.fromJson(Map<String, dynamic> json, String routeType) {
    final route = json['routes'][0];
    final geometry = route['geometry'];
    final coordinates = _decodePolyline(geometry);

    return OsrmRoute(
      coordinates: coordinates,
      distance: route['distance'] / 1000.0, // Convert to km
      duration: route['duration'].toDouble(), // in seconds
      routeType: routeType,
      instructions: _extractInstructions(route),
    );
  }

  static List<LatLng> _decodePolyline(String encoded) {
    List<LatLng> coordinates = [];
    int index = 0;
    int lat = 0;
    int lng = 0;

    while (index < encoded.length) {
      int b, shift = 0, result = 0;
      do {
        b = encoded.codeUnitAt(index++) - 63;
        result |= (b & 0x1f) << shift;
        shift += 5;
      } while (b >= 0x20);
      int dlat = ((result & 1) != 0 ? ~(result >> 1) : (result >> 1));
      lat += dlat;

      shift = 0;
      result = 0;
      do {
        b = encoded.codeUnitAt(index++) - 63;
        result |= (b & 0x1f) << shift;
        shift += 5;
      } while (b >= 0x20);
      int dlng = ((result & 1) != 0 ? ~(result >> 1) : (result >> 1));
      lng += dlng;

      coordinates.add(LatLng(lat / 1E5, lng / 1E5));
    }

    return coordinates;
  }

  static List<String> _extractInstructions(Map<String, dynamic> route) {
    List<String> instructions = [];
    if (route.containsKey('legs')) {
      for (var leg in route['legs']) {
        if (leg.containsKey('steps')) {
          for (var step in leg['steps']) {
            if (step.containsKey('maneuver') && step['maneuver'].containsKey('instruction')) {
              instructions.add(step['maneuver']['instruction']);
            }
          }
        }
      }
    }
    return instructions;
  }
}
