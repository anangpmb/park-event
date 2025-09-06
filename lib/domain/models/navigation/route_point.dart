import 'package:latlong2/latlong.dart';

class RoutePoint {
  final LatLng latLng;
  final double distance;
  final double duration;
  final String instruction;

  RoutePoint({
    required this.latLng,
    required this.distance,
    required this.duration,
    required this.instruction,
  });
}
