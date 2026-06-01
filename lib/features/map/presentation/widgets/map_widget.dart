import 'package:cure_app/features/map/presentation/cubit/map_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class MapWidget extends StatelessWidget {
  const MapWidget({super.key});


  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MapCubit, MapState>(
      builder: (context, state) {
        MapCubit locationCubit = context.read<MapCubit>();
        return FlutterMap(
          mapController: locationCubit.mapController,
          options: MapOptions(
            minZoom: 2,
            maxZoom: 19,
            keepAlive: true,
            initialCenter: const LatLng(
              30.3275166,
              32.2976755,
            ), // todo : change this location
            onTap: (tapPosition, point) => locationCubit.selectLocattion(point),
          ),
          children: [
            TileLayer(
              retinaMode: false,
              urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
            ),
            MarkerLayer(markers: locationCubit.markers),
          ],
        );
      },
    );
  }
}
