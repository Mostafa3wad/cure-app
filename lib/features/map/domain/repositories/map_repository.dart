import 'package:cure_app/core/error/failures.dart';
import 'package:cure_app/features/map/domain/entities/doctor_location_entity.dart';
import 'package:dartz/dartz.dart';
import 'package:latlong2/latlong.dart';

abstract class MapRepository {
  Future<Either<Failure, List<DoctorLocationEntity>>> getAllDoctorsByLocation({
    required LatLng location,
    required int radiusKm,
  });

  Future<Either<Failure, List<DoctorLocationEntity>>> doctorsSort(
    DoctorSortTyps type,
  );
}
