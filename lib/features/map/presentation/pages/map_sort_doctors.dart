import 'package:cure_app/features/map/domain/entities/doctor_location_entity.dart';
import 'package:cure_app/features/map/presentation/widgets/map_sort_widget.dart';
import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';

class MapSortDoctors extends StatelessWidget {
  const MapSortDoctors({super.key, required this.args});
  final MapSortArgs args;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          MapSortWidget(latLng: args.latLng, doctors: args.doctors),
          Positioned(
            top: 70,
            left: 40,
            child: Container(
              height: 45,
              width: 45,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withValues(alpha: 0.5),
                    spreadRadius: 5,
                    blurRadius: 4,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.arrow_back_ios_new_outlined),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class MapSortArgs {
  final LatLng latLng;
  final List<DoctorLocationEntity> doctors;

  MapSortArgs({required this.latLng, required this.doctors});
}
