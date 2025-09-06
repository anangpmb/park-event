import 'package:latlong2/latlong.dart';

class GraphNode {
  final LatLng latLng;
  final String id;
  Map<String, double> connections;
  double distance;
  String? previousNode;
  bool visited;

  GraphNode({
    required this.latLng,
    required this.id,
    this.distance = double.infinity,
    this.visited = false,
    this.previousNode,
  }) : connections = {};

  void addConnection(String nodeId, double weight) {
    connections[nodeId] = weight;
  }
}
