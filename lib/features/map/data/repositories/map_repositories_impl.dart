import 'package:cure_app/core/error/exceptions.dart';
import 'package:cure_app/core/error/failures.dart';
import 'package:cure_app/core/network/network_info.dart';
import 'package:cure_app/features/map/data/datasources/remote_datasources/map_remote_datasource.dart';
import 'package:cure_app/features/map/domain/entities/doctor_location_entity.dart';
import 'package:cure_app/features/map/domain/repositories/map_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:latlong2/latlong.dart';

class MapRepositoriesImpl implements MapRepository {
  final MapRemoteDatasource mapRemoteDatasource;
  final NetworkInfo networkInfo;

  MapRepositoriesImpl(this.mapRemoteDatasource, this.networkInfo);

  @override
  Future<Either<Failure, List<DoctorLocationEntity>>> getAllDoctorsByLocation({
    required LatLng location,
    required int radiusKm,
  }) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteDoctors = await mapRemoteDatasource.getAllDoctorsByLocation(
          location: location,
          radiusKm: radiusKm,
        );
        return Right(remoteDoctors);
      } on ServerException {
        return const Left(ServerFailure());
      }
    } else {
      return const Left(OfflineFailure());
    }
  }

  @override
  Future<Either<Failure, List<DoctorLocationEntity>>> doctorsSort(
    DoctorSortTyps type,
  ) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteDoctors = await mapRemoteDatasource.doctorsSort(type);
        return Right(remoteDoctors);
      } catch (e) {
        return Left(MapFailure(message: e.toString()));
      }
    } else {
      return const Left(OfflineFailure());
    }
  }
}
