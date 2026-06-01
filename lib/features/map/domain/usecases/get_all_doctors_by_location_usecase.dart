import 'package:cure_app/core/error/failures.dart';
import 'package:cure_app/features/map/domain/entities/doctor_location_entity.dart';
import 'package:cure_app/features/map/domain/repositories/map_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:latlong2/latlong.dart';

class GetAllDoctorsByLocationUsecase {
  final MapRepository repository;

  GetAllDoctorsByLocationUsecase(this.repository);

  Future<Either<Failure, List<DoctorLocationEntity>>> call({
    required LatLng location,
    required int radiusKm,
  }) async => await repository.getAllDoctorsByLocation(
    location: location,
    radiusKm: radiusKm,
  );
}
