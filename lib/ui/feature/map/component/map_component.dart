import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_map_animations/flutter_map_animations.dart';
import 'package:flutter_svg/svg.dart';
import 'package:latlong2/latlong.dart';
import 'package:park_navigate/domain/models/event/event.dart';
import 'package:park_navigate/generated/assets.dart';
import 'package:park_navigate/ui/feature/map/map_view_model.dart';
import 'package:park_navigate/utils/helper/dialog.dart';
import 'package:park_navigate/utils/res/colors.dart';

class MapComponent extends StatefulWidget  {
  MapComponent({super.key, this.userLocation, this.event, this.routePoints});

  final LatLng? userLocation;
  final Event? event;
  final List<LatLng>? routePoints;

  @override
  State<MapComponent> createState() => _MapComponentState();
}

class _MapComponentState extends State<MapComponent> with TickerProviderStateMixin {

  late final AnimatedMapController _amc = AnimatedMapController(
    vsync: this,
    duration: const Duration(milliseconds: 600),
    curve: Curves.easeInOut,
  );
  @override
  Widget build(BuildContext context) {

    return FlutterMap(
      mapController: _amc.mapController,
      options: MapOptions(
        initialCenter:
        widget.userLocation ??
            LatLng(-6.2088, 106.8456),
        initialZoom: 13.0,
        initialCameraFit: CameraFit.coordinates(
          coordinates: [
            widget.userLocation!,
            widget.event!.location,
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
        if (widget.routePoints != null)
          PolylineLayer(
            polylines: [
              Polyline(
                points: widget.routePoints!,
                color: MyColors.blue,
                strokeWidth: 4.0,
              ),
            ],
          ),
        MarkerLayer(
          markers: [
            if (widget.userLocation != null)
              Marker(
                point: widget.userLocation!,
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
            if (widget.event != null)
              Marker(
                point: widget.event!.location,
                child: InkWell(
                  onTap: (){
                    CustomDialog().showEventBarcode(context, widget.event!);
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
                        colorFilter: ColorFilter.mode(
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
    );
  }
}
