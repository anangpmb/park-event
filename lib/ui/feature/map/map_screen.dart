import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:park_navigate/config/core/base_state.dart';
import 'package:park_navigate/domain/models/event/event.dart';
import 'package:park_navigate/generated/assets.dart';
import 'package:park_navigate/ui/feature/event/list/component/event_card_horizontal.dart';
import 'package:park_navigate/ui/feature/map/map_view_model.dart';
import 'package:park_navigate/utils/helper/dialog.dart';
import 'package:park_navigate/utils/res/colors.dart';
import 'package:latlong2/latlong.dart';

import 'map_state.dart';

class MapScreen extends StatelessWidget {
  const MapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final events = Event.Events;
    final viewModel = context.read<MapViewModel>();
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<MapViewModel, BaseState>(
          builder: (context, state) {
            if (state is BaseLoading) {
              return Center(
                child: CircularProgressIndicator(color: MyColors.primary),
              );
            }
            if (state is BaseSuccess) {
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
                    child: Stack(
                      children: [
                        Positioned.fill(
                          child: data.userLocation == null
                              ? Container()
                              : FlutterMap(
                                  mapController: viewModel.mapController,
                                  options: MapOptions(
                                    initialCenter:
                                        data.userLocation ??
                                        LatLng(-6.2088, 106.8456),
                                    initialZoom: 13.0,
                                    initialCameraFit: CameraFit.coordinates(
                                      coordinates: [
                                        data.userLocation!,
                                        data.event!.location,
                                      ],
                                    ),
                                  ),
                                  children: [
                                    TileLayer(
                                      urlTemplate:
                                          'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                                      userAgentPackageName:
                                          'com.anang.park_navigate',
                                    ),
                                    if (data.routePoints.isNotEmpty)
                                      PolylineLayer(
                                        polylines: [
                                          Polyline(
                                            points: data.routePoints,
                                            color: MyColors.blue,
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
                                              child: Padding(
                                                padding: const EdgeInsets.all(
                                                  4.0,
                                                ),
                                                child: SvgPicture.asset(
                                                  Assets.iconUserMarker,
                                                  colorFilter: ColorFilter.mode(
                                                    Colors.white,
                                                    BlendMode.srcIn,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),

                                        if (data.event != null)
                                          Marker(
                                            point: data.event!.location,
                                            child: InkWell(
                                              onTap: () {
                                                CustomDialog().showEventBarcode(
                                                  context,
                                                  data.event!,
                                                );
                                              },
                                              child: Container(
                                                decoration: BoxDecoration(
                                                  color: Colors.red,
                                                  shape: BoxShape.circle,
                                                  border: Border.all(
                                                    color: Colors.white,
                                                    width: 2,
                                                  ),
                                                ),
                                                child: Padding(
                                                  padding: const EdgeInsets.all(
                                                    4.0,
                                                  ),
                                                  child: SvgPicture.asset(
                                                    Assets.iconConcertMarker,
                                                    width: 20,
                                                    colorFilter:
                                                        ColorFilter.mode(
                                                          Colors.white,
                                                          BlendMode.srcIn,
                                                        ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                      ],
                                    ),
                                  ],
                                ),
                        ),
                        Positioned(
                          top: 16,
                          right: 16,
                          left: 16,
                          child: InkWell(
                            onTap: () {
                              CustomDialog().showMyEventList(context, (event) {
                                viewModel.selectEvent(event);
                                context.pop();
                              });
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(150),
                                color: isDark
                                    ? MyColors.primary.withAlpha(200)
                                    : MyColors.primary_light.withAlpha(150),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8.0,
                                  vertical: 4,
                                ),
                                child: Row(
                                  children: [
                                    Expanded(
                                      flex: 1,
                                      child: Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Text(
                                          "${data.event?.title}",
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodyMedium
                                              ?.copyWith(
                                                fontWeight: FontWeight.bold,
                                              ),
                                        ),
                                      ),
                                    ),
                                    Icon(Icons.arrow_drop_down),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),

                        // AnimatedPositioned(
                        //   duration: const Duration(seconds: 1),
                        //   curve: Curves.easeInOut,
                        //   left: 0,
                        //   right: 0,
                        //   bottom: data.isShowOptions ? 80 : -294,
                        //   child: Container(
                        //     height: 294,
                        //     width: double.infinity,
                        //     child: ListView.builder(
                        //       shrinkWrap: true,
                        //       scrollDirection: Axis.horizontal,
                        //       padding: EdgeInsets.fromLTRB(8, 16, 8, 0),
                        //       itemCount: events.length,
                        //       itemBuilder: (context, index) {
                        //         final event = events[index];
                        //         return EventCardHorizontal(
                        //           isSelected: event.id == data.event!.id,
                        //           event: event,
                        //           onClick: () {
                        //             viewModel.selectEvent(event);
                        //           },
                        //         );
                        //       },
                        //     ),
                        //   ),
                        // ),
                        AnimatedPositioned(
                          duration: const Duration(seconds: 1),
                          curve: Curves.easeInOut,
                          right: 24,
                          bottom: data.isShowOptions ? 96 : -120,
                          child: InkWell(
                            onTap: () {
                              viewModel.navigateToGoogleMaps(
                                data.event!.location.latitude,
                                data.event!.location.longitude,
                              );
                            },
                            child: AnimatedContainer(
                              duration: Duration(milliseconds: 300),
                              width: 64,
                              height: 64,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: data.isAutoFollow
                                    ? MyColors.pink
                                    : MyColors.primary,
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(6.0),
                                child: SvgPicture.asset(
                                   Assets.iconDirection,
                                  colorFilter: ColorFilter.mode(
                                    Colors.white,
                                    BlendMode.srcIn,
                                  ),
                                  fit: BoxFit.scaleDown,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            }
            return Container();
          },
        ),
      ),
    );
  }
}
