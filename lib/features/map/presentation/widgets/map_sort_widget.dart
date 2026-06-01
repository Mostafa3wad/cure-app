import 'package:cure_app/features/map/domain/entities/doctor_location_entity.dart';
import 'package:cure_app/features/map/presentation/cubit/map_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class MapSortWidget extends StatefulWidget {
  const MapSortWidget({super.key, required this.latLng, required this.doctors});
  final LatLng latLng;
  final List<DoctorLocationEntity> doctors;

  @override
  State<MapSortWidget> createState() => _MapSortWidgetState();
}

class _MapSortWidgetState extends State<MapSortWidget> {
  @override
  void initState() {
    context.read<MapCubit>().makeDoctorsMarkers(widget.doctors);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MapCubit, MapState>(
      builder: (context, state) {
        final cubit = context.read<MapCubit>();
        return FlutterMap(
          mapController: cubit.mapController,
          options: MapOptions(
            maxZoom: 19,
            minZoom: 10,
            keepAlive: true,
            initialCenter: LatLng(
              widget.doctors[0].latitude,
              widget.doctors[0].longitude,
            ),
          ),
          children: [
            TileLayer(
              retinaMode: false,
              urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
            ),
            MarkerLayer(markers: cubit.markers),
          ],
        );
      },
    );
  }
}
