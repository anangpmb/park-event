import 'dart:convert';
import 'dart:math';

import 'package:http/http.dart' as http;
import 'package:latlong2/latlong.dart';
import 'package:park_navigate/domain/models/navigation/graph_node.dart';
import 'package:park_navigate/domain/models/navigation/route_point.dart';

class NavigationService {
  static const String osrmBaseUrl = 'http://router.project-osrm.org';

  // Cache for storing route segments
  final Map<String, List<LatLng>> _routeCache = {};

  /// Get route from OSRM service
  Future<List<LatLng>> getOSRMRoute(LatLng start, LatLng end) async {
    final String cacheKey =
        '${start.longitude},${start.latitude};${end.longitude},${end.latitude}';

    if (_routeCache.containsKey(cacheKey)) {
      return _routeCache[cacheKey]!;
    }

    try {
      final String url =
          '$osrmBaseUrl/route/v1/driving/'
          '${start.longitude},${start.latitude};${end.longitude},${end.latitude}'
          '?overview=full&geometries=geojson&steps=true&alternatives=3';

      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);

        if (data['routes'] != null && (data['routes'] as List).isNotEmpty) {
          final route = data['routes'][0];
          final geometry = route['geometry']['coordinates'] as List;

          final List<LatLng> routePoints = geometry
              .map((coord) => LatLng(coord[1].toDouble(), coord[0].toDouble()))
              .toList();

          _routeCache[cacheKey] = routePoints;
          return routePoints;
        }
      }
    } catch (e) {
      print('Error getting OSRM route: $e');
    }

    // Fallback to direct line if OSRM fails
    return [start, end];
  }

  Future<List<LatLng>> getOSRMTrip(String coordinate) async {
    final String cacheKey = coordinate;

    if (_routeCache.containsKey(cacheKey)) {
      return _routeCache[cacheKey]!;
    }

    final String url =
        '$osrmBaseUrl/trip/v1/driving/'
        '$coordinate'
        '?source=first&destination=last&roundtrip=false'
        '&overview=full&geometries=polyline6';

    print(url);

    final res = await http.get(Uri.parse(url));

    if (res.statusCode != 200) {
      throw Exception('OSRM trip failed');
    }
    final Map<String, dynamic> data = json.decode(res.body);
    final geometry = data['trips'][0]['geometry'] as String;
    return decodePolyline6(geometry); // implement polyline6 decoder
  }

  /// Calculate distance between two LatLng points using Haversine formula
  double calculateDistance(LatLng point1, LatLng point2) {
    const double earthRadius = 6371000; // meters

    final double lat1Rad = point1.latitude * pi / 180;
    final double lat2Rad = point2.latitude * pi / 180;
    final double deltaLatRad = (point2.latitude - point1.latitude) * pi / 180;
    final double deltaLngRad = (point2.longitude - point1.longitude) * pi / 180;

    final double a =
        sin(deltaLatRad / 2) * sin(deltaLatRad / 2) +
        cos(lat1Rad) *
            cos(lat2Rad) *
            sin(deltaLngRad / 2) *
            sin(deltaLngRad / 2);

    final double c = 2 * atan2(sqrt(a), sqrt(1 - a));

    return earthRadius * c;
  }

  /// Build graph from waypoints using OSRM
  Future<Map<String, GraphNode>> buildRouteGraph(List<LatLng> waypoints) async {
    final Map<String, GraphNode> graph = {};

    // Create nodes
    for (int i = 0; i < waypoints.length; i++) {
      final String nodeId = 'node_$i';
      graph[nodeId] = GraphNode(latLng: waypoints[i], id: nodeId);
    }

    // Create connections between all waypoints
    for (int i = 0; i < waypoints.length; i++) {
      for (int j = i + 1; j < waypoints.length; j++) {
        try {
          final route = await getOSRMRoute(waypoints[i], waypoints[j]);
          final double distance = _calculateRouteDistance(route);

          graph['node_$i']!.addConnection('node_$j', distance);
          graph['node_$j']!.addConnection('node_$i', distance);
        } catch (e) {
          // Fallback to direct distance
          final double distance = calculateDistance(waypoints[i], waypoints[j]);
          graph['node_$i']!.addConnection('node_$j', distance);
          graph['node_$j']!.addConnection('node_$i', distance);
        }
      }
    }

    return graph;
  }

  /// Calculate total distance of a route
  double _calculateRouteDistance(List<LatLng> route) {
    double totalDistance = 0;
    for (int i = 0; i < route.length - 1; i++) {
      totalDistance += calculateDistance(route[i], route[i + 1]);
    }
    return totalDistance;
  }

  /// Dijkstra's algorithm implementation
  List<String> dijkstra(
    Map<String, GraphNode> graph,
    String startId,
    String endId,
  ) {
    // Initialize
    for (var node in graph.values) {
      node.distance = double.infinity;
      node.visited = false;
      node.previousNode = null;
    }

    graph[startId]!.distance = 0;

    final List<String> unvisited = graph.keys.toList();

    while (unvisited.isNotEmpty) {
      // Find unvisited node with minimum distance
      String currentId = unvisited.reduce(
        (a, b) => graph[a]!.distance < graph[b]!.distance ? a : b,
      );

      if (graph[currentId]!.distance == double.infinity) break;

      // Mark as visited
      graph[currentId]!.visited = true;
      unvisited.remove(currentId);

      // Update distances to neighbors
      for (var connection in graph[currentId]!.connections.entries) {
        final String neighborId = connection.key;
        final double weight = connection.value;

        if (!graph[neighborId]!.visited) {
          final double newDistance = graph[currentId]!.distance + weight;

          if (newDistance < graph[neighborId]!.distance) {
            graph[neighborId]!.distance = newDistance;
            graph[neighborId]!.previousNode = currentId;
          }
        }
      }

      // Early termination if we reached the end
      if (currentId == endId) break;
    }

    // Reconstruct path
    final List<String> path = [];
    String? current = endId;

    while (current != null) {
      path.insert(0, current);
      current = graph[current]!.previousNode;
    }

    return path.isNotEmpty && path.first == startId ? path : [];
  }

  /// Get optimized route through multiple waypoints
  Future<List<LatLng>> getOptimizedRoute(List<LatLng> waypoints) async {
    if (waypoints.length < 2) {
      throw ArgumentError('At least 2 waypoints are required');
    }

    if (waypoints.length == 2) {
      return await getOSRMRoute(waypoints.first, waypoints.last);
    }

    // Build graph
    final graph = await buildRouteGraph(waypoints);

    // Find optimal path using Dijkstra
    final optimalPath = dijkstra(
      graph,
      'node_0',
      'node_${waypoints.length - 1}',
    );

    if (optimalPath.isEmpty) {
      throw Exception('No route found between waypoints');
    }

    // Get detailed route for each segment
    final List<LatLng> finalRoute = [];

    for (int i = 0; i < optimalPath.length - 1; i++) {
      final int startIndex = int.parse(optimalPath[i].split('_')[1]);
      final int endIndex = int.parse(optimalPath[i + 1].split('_')[1]);

      final segmentRoute = await getOSRMRoute(
        waypoints[startIndex],
        waypoints[endIndex],
      );

      // Add segment points (skip first point if not the first segment to avoid duplicates)
      if (i == 0) {
        finalRoute.addAll(segmentRoute);
      } else {
        finalRoute.addAll(segmentRoute.skip(1));
      }
    }

    return finalRoute;
  }

  Future<List<RoutePoint>> getRouteWithInstructions(
    LatLng start,
    LatLng end,
  ) async {
    try {
      final String url =
          '$osrmBaseUrl/route/v1/driving/'
          '${start.longitude},${start.latitude};${end.longitude},${end.latitude}'
          '?overview=full&geometries=geojson&steps=true';

      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);

        if (data['routes'] != null && (data['routes'] as List).isNotEmpty) {
          final route = data['routes'][0];
          final legs = route['legs'] as List;
          final List<RoutePoint> routePoints = [];

          for (var leg in legs) {
            final steps = leg['steps'] as List;

            for (var step in steps) {
              final geometry = step['geometry']['coordinates'] as List;
              final String instruction =
                  step['maneuver']['instruction'] ?? 'Continue';
              final double distance = step['distance'].toDouble();
              final double duration = step['duration'].toDouble();

              for (var coord in geometry) {
                routePoints.add(
                  RoutePoint(
                    latLng: LatLng(coord[1].toDouble(), coord[0].toDouble()),
                    distance: distance,
                    duration: duration,
                    instruction: instruction,
                  ),
                );
              }
            }
          }

          return routePoints;
        }
      }
    } catch (e) {
      print('Error getting route with instructions: $e');
    }

    // Fallback
    return [
      RoutePoint(latLng: start, distance: 0, duration: 0, instruction: 'Start'),
      RoutePoint(
        latLng: end,
        distance: calculateDistance(start, end),
        duration: calculateDistance(start, end) / 50, // Rough estimate
        instruction: 'Arrive at destination',
      ),
    ];
  }

  List<LatLng> decodePolyline6(String polyline) {
    final List<LatLng> points = [];
    int index = 0, lat = 0, lng = 0;

    while (index < polyline.length) {
      int result = 0, shift = 0, byte;

      // latitude
      do {
        byte = polyline.codeUnitAt(index++) - 63;
        result |= (byte & 0x1f) << shift;
        shift += 5;
      } while (byte >= 0x20);
      final dlat = ((result & 1) != 0) ? ~(result >> 1) : (result >> 1);
      lat += dlat;

      // longitude
      result = 0;
      shift = 0;
      do {
        byte = polyline.codeUnitAt(index++) - 63;
        result |= (byte & 0x1f) << shift;
        shift += 5;
      } while (byte >= 0x20);
      final dlng = ((result & 1) != 0) ? ~(result >> 1) : (result >> 1);
      lng += dlng;

      points.add(LatLng(lat / 1e6, lng / 1e6));
    }
    return points;
  }

  /// Encode a sequence of LatLng into polyline6 (1e-6 precision).
  String encodePolyline6(Iterable<LatLng> points) {
    int lastLat = 0, lastLng = 0;
    final StringBuffer out = StringBuffer();

    for (final p in points) {
      final lat = (p.latitude * 1e6).round();
      final lng = (p.longitude * 1e6).round();

      _encodeValue(lat - lastLat, out);
      _encodeValue(lng - lastLng, out);

      lastLat = lat;
      lastLng = lng;
    }
    return out.toString();
  }

  void _encodeValue(int value, StringBuffer out) {
    value = value < 0 ? ~(value << 1) : (value << 1);
    while (value >= 0x20) {
      out.writeCharCode((0x20 | (value & 0x1f)) + 63);
      value >>= 5;
    }
    out.writeCharCode(value + 63);
  }

}
