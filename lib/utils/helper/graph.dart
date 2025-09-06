import 'package:latlong2/latlong.dart';

class Graph {
  Map<String, Map<String, double>> adjacencyList = {};

  void addEdge(String from, String to, double weight) {
    if (!adjacencyList.containsKey(from)) {
      adjacencyList[from] = {};
    }
    if (!adjacencyList.containsKey(to)) {
      adjacencyList[to] = {};
    }
    adjacencyList[from]![to] = weight;
    adjacencyList[to]![from] = weight; // For undirected graph
  }

  List<String> dijkstra(String start, String end) {
    Map<String, double> distances = {};
    Map<String, String?> previous = {};
    List<String> unvisited = [];

    // Initialize distances
    for (String vertex in adjacencyList.keys) {
      distances[vertex] = vertex == start ? 0.0 : double.infinity;
      previous[vertex] = null;
      unvisited.add(vertex);
    }

    while (unvisited.isNotEmpty) {
      // Find vertex with minimum distance
      String current = unvisited.reduce((a, b) =>
      distances[a]! < distances[b]! ? a : b);

      unvisited.remove(current);

      if (current == end) break;

      if (adjacencyList[current] != null) {
        for (String neighbor in adjacencyList[current]!.keys) {
          if (unvisited.contains(neighbor)) {
            double alt = distances[current]! + adjacencyList[current]![neighbor]!;
            if (alt < distances[neighbor]!) {
              distances[neighbor] = alt;
              previous[neighbor] = current;
            }
          }
        }
      }
    }

    // Reconstruct path
    List<String> path = [];
    String? current = end;
    while (current != null) {
      path.insert(0, current);
      current = previous[current];
    }

    return path.isEmpty || path[0] != start ? [] : path;
  }

}