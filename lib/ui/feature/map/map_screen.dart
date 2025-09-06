import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:park_navigate/config/core/base_state.dart';
import 'package:park_navigate/domain/models/event/event.dart';
import 'package:park_navigate/ui/feature/map/map_view_model.dart';
import 'package:park_navigate/utils/res/colors.dart';
import 'package:latlong2/latlong.dart';

import 'map_state.dart';

class MapScreen extends StatelessWidget {
  const MapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.read<MapViewModel>();
    MapController mapController = MapController();

    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<MapViewModel, BaseState>(
          builder: (context, state) {
            if (state is BaseLoading) {
              return Center(
                child: CircularProgressIndicator(color: MyColors.primary),
              );
            }
            final successState = state as BaseSuccess<MapState>;
            final data = successState.data;
            return Column(
              children: [
                if (data.routeInfo.isNotEmpty)
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(16),
                    color: Colors.teal.withOpacity(0.1),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Route to ${data.event?.title}',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(data.routeInfo),
                      ],
                    ),
                  ),
                Expanded(
                  child: FlutterMap(
                    mapController: mapController,
                    options: MapOptions(
                      initialCenter:
                          data.userLocation ?? LatLng(-6.2088, 106.8456),
                      initialZoom: 13.0,
                    ),
                    children: [
                      TileLayer(
                        urlTemplate:
                            'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                        userAgentPackageName: 'com.anang.park_navigate',
                      ),
                      if (data.routePoints.isNotEmpty)
                        PolylineLayer(
                          polylines: [
                            Polyline(
                              points: data.routePoints,
                              color: Colors.teal,
                              strokeWidth: 4.0,
                            ),
                          ],
                        ),
                      MarkerLayer(
                        markers: [
                          if (data.userLocation != null)
                            Marker(
                              point: data.userLocation!,
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.blue,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: Colors.white,
                                    width: 2,
                                  ),
                                ),
                                child: Icon(
                                  Icons.my_location,
                                  color: Colors.white,
                                  size: 20,
                                ),
                              ),
                            ),
                          if (data.event != null)
                            Marker(
                              point: data.event!.location,
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.red,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: Colors.white,
                                    width: 2,
                                  ),
                                ),
                                child: Icon(
                                  Icons.location_on,
                                  color: Colors.white,
                                  size: 20,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
      floatingActionButton: BlocBuilder<MapViewModel, BaseState>(
        builder: (context, state) {
          if (state is BaseSuccess) {
            final successState = state as BaseSuccess<MapState>;

            return FloatingActionButton(
              onPressed: () {
                _startNavigation(context, successState.data.event!);
              },
              backgroundColor: Colors.green,
              child: Icon(Icons.play_arrow, color: Colors.white),
            );
          }

          return Container();
        },
      ),
    );
  }

  void _startNavigation(BuildContext context, Event event) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Mulai Navigasi'),
          content: Text(
            'Navigasi ke ${Event.Events.first.title} akan dimulai. Ikuti petunjuk arah yang diberikan.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('OK'),
            ),
          ],
        );
      },
    );
  }
}
