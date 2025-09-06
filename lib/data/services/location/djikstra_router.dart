import 'package:latlong2/latlong.dart';
import 'package:park_navigate/data/services/location/osrm_service.dart';
import 'package:park_navigate/domain/models/navigation/osrm_route.dart';

class DijkstraRouter {
  // Main optimization function
  /// Get optimized route through multiple waypoints
  // Future<List<OsrmRoute>> getOptimizedRoute(List<LatLng> waypoints) async {
  //   if (waypoints.length < 2) {
  //     throw ArgumentError('At least 2 waypoints are required');
  //   }
  //
  //   if (waypoints.length == 2) {
  //     return await OSRMService().getRoutes(waypoints.first, waypoints.last);
  //   }
  //
  //   // Build graph
  //   final graph = await buildRouteGraph(waypoints);
  //
  //   // Find optimal path using Dijkstra
  //   final optimalPath = dijkstra(graph, 'node_0', 'node_${waypoints.length - 1}');
  //
  //   if (optimalPath.isEmpty) {
  //     throw Exception('No route found between waypoints');
  //   }
  //
  //   // Get detailed route for each segment
  //   final List<OsrmRoute> finalRoute = [];
  //
  //   for (int i = 0; i < optimalPath.length - 1; i++) {
  //     final int startIndex = int.parse(optimalPath[i].split('_')[1]);
  //     final int endIndex = int.parse(optimalPath[i + 1].split('_')[1]);
  //
  //     final segmentRoute = await OSRMService().getRoutes(
  //       waypoints[startIndex],
  //       waypoints[endIndex],
  //     );
  //
  //     // Add segment points (skip first point if not the first segment to avoid duplicates)
  //     if (i == 0) {
  //       finalRoute.addAll(segmentRoute);
  //     } else {
  //       finalRoute.addAll(segmentRoute.skip(1));
  //     }
  //   }
  //
  //   return finalRoute;
  // }



}