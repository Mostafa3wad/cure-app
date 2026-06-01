import 'package:cure_app/core/error/exceptions.dart';
import 'package:cure_app/core/network/api_endpoints.dart';
import 'package:cure_app/core/network/dio_service.dart';
import 'package:cure_app/features/map/data/models/doctor_location_model.dart';
import 'package:cure_app/features/map/domain/entities/doctor_location_entity.dart';
import 'package:latlong2/latlong.dart';

abstract class MapRemoteDatasource {
  Future<List<DoctorLocationModel>> getAllDoctorsByLocation({
    required LatLng location,
    required int radiusKm,
  });
  Future<List<DoctorLocationModel>> doctorsSort(DoctorSortTyps type);
}

class MapRemoteDatasourceImpl implements MapRemoteDatasource {
  final DioService dioService;

  MapRemoteDatasourceImpl(this.dioService);
  List<DoctorLocationModel> _allDoctors = [];
  @override
  Future<List<DoctorLocationModel>> getAllDoctorsByLocation({
    required LatLng location,
    required int radiusKm,
  }) async {
    final response = await dioService.get(
      ApiEndpoints.searchByLocation,
      query: {
        'latitude': location.latitude,
        'longitude': location.longitude,
        'radiusKm': radiusKm,
      },
    );
    if (response.statusCode == 200) {
      final data = response.data;
      final listJson = (data['data'] ?? []) as List<dynamic>;
      final doctors = listJson
          .map((e) => DoctorLocationModel.fromJson(e as Map<String, dynamic>))
          .toList();
      _allDoctors = doctors;
      return doctors;
    } else {
      throw const ServerException('Failed to fetch data');
    }
  }

  @override
  Future<List<DoctorLocationModel>> doctorsSort(DoctorSortTyps type) async {
    switch (type) {
      case DoctorSortTyps.priceHigh:
        _allDoctors.sort((a, b) => b.price.compareTo(a.price));
        return _allDoctors;
      case DoctorSortTyps.priceLow:
        _allDoctors.sort((a, b) => a.price.compareTo(b.price));
        return _allDoctors;
      default:
        _allDoctors.sort((a, b) => b.rating.compareTo(a.rating));
        return _allDoctors;
    }
  }
}
