import 'dart:developer';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:cure_app/core/helpers/app_local_storage_helper.dart';
import 'package:cure_app/core/models/user_model.dart';
import 'package:cure_app/features/map/domain/entities/doctor_location_entity.dart';
import 'package:cure_app/features/profile/domain/usecases/update_profile_usecase.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cure_app/core/constants/app_assets.dart';
import 'package:cure_app/core/utils/get_address.dart';
import 'package:cure_app/features/map/domain/usecases/get_all_doctors_by_location_usecase.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:latlong2/latlong.dart';
import 'package:location/location.dart';
import '../../domain/usecases/doctor_sort_usecase.dart';

part 'map_state.dart';

class MapCubit extends Cubit<MapState> {
  MapCubit(
    this._getAllDoctorsByLocationUsecase,
    this._doctorSortUsecase,
    this._updateProfileUsecase,
  ) : super(MapInitial());

  final GetAllDoctorsByLocationUsecase _getAllDoctorsByLocationUsecase;
  final DoctorSortUsecase _doctorSortUsecase;
  final UpdateProfileUsecase _updateProfileUsecase;

  MapController mapController = MapController();
  LocationData? currentLocation;
  List<Marker> markers = [];
  List<DoctorLocationEntity> doctors = [];
  String? address = '';

  int? selectedIndex;

  bool isSearchAcrive = false;

  void makeDoctorsMarkers(List<DoctorLocationEntity> doctors) {
    markers.clear();
    for (var element in doctors) {
      markers.add(
        Marker(
          height: 80.h,
          width: 70.w,
          child: Stack(
            children: [
              SizedBox(
                height: 100.h,
                width: 100.w,
                child: SvgPicture.asset(AppAssets.marker),
              ),
              if (element.imgUrl != null)
                Positioned(
                  top: 11,
                  left: 15,
                  child: CircleAvatar(
                    radius: 20.r,
                    child: ClipOval(
                      child: CachedNetworkImage(
                        imageUrl: element.imgUrl!,
                        width: 55.w,
                        height: 70.h,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          point: LatLng(element.latitude, element.longitude),
        ),
      );
    }
  }

  Future<void> getAllDoctorsByLocation() async {
    emit(MapInitial());
    int radiusKm = 50;
    final LocalStorageService localStorageService = LocalStorageService();
    UserModel? user = localStorageService.getCachedUser();

    final result = await _getAllDoctorsByLocationUsecase(
      location: LatLng(user!.latitude!, user.longitude!),
      radiusKm: radiusKm,
    );

    result.fold((left) => emit(GetAllDoctorsError()), (right) {
      doctors = right;
      emit(GetAllDoctorsSuccess(right));
    });
  }

  void getAddress() {
    emit(LoadingLastAddress());
    final LocalStorageService localStorageService = LocalStorageService();
    UserModel? user = localStorageService.getCachedUser();
    if (user != null && user.address.isNotEmpty) {
      address = user.address;
      emit(GetLastAddress());
    }
  }

  Future<void> getCurrentLocation() async {
    Location location = Location();
    try {
      LocationData userLocation = await location.getLocation();
      currentLocation = userLocation;
      markers.clear();
      markers.add(
        Marker(
          height: 60.h,
          width: 40.w,
          child: SvgPicture.asset(AppAssets.marker),
          point: LatLng(userLocation.latitude!, userLocation.longitude!),
        ),
      );
      address = await writeAddress(
        userLocation.latitude!,
        userLocation.longitude!,
      );
      mapController.move(
        LatLng(userLocation.latitude!, userLocation.longitude!),
        19,
      );
    } on PlatformException catch (e) {
      emit(LocationPermissionError(message: e.message.toString()));
    }
    emit(GetCurrentLocationSuccess());
  }

  void selectLocattion(LatLng p) async {
    emit(MapInitial());
    currentLocation = LocationData.fromMap({
      'latitude': p.latitude,
      'longitude': p.longitude,
    });
    try {
      markers.clear();
      markers.add(
        Marker(
          height: 60.h,
          width: 40.w,
          child: SvgPicture.asset(AppAssets.marker),
          point: LatLng(p.latitude, p.longitude),
        ),
      );
      address = await writeAddress(p.latitude, p.longitude);
      emit(LocationSelected());
    } catch (e) {
      emit(MapError(message: e.toString()));
    }
  }

  void confirmLocation() async {
    if (address!.isNotEmpty) {
      emit(ConfirmingLocationState());
      try {
        final LocalStorageService localStorageService = LocalStorageService();
        UserModel? user = localStorageService.getCachedUser();
        log(
          'Updating profile with new location: ${currentLocation!.latitude}, ${currentLocation!.longitude}, $address',
        );
        await _updateProfileUsecase(
          name: user!.name,
          email: user.email,
          phoneNumber: user.phoneNumber,
          birthDate: user.birthDate.toIso8601String(),
          latitude: currentLocation!.latitude,
          longitude: currentLocation!.longitude,
          address: address!,
        );

        localStorageService.cacheUser(
          user.copyWith(
            address: address!,
            latitude: currentLocation!.latitude,
            longitude: currentLocation!.longitude,
          ),
        );
      } catch (e) {
        emit(MapError(message: e.toString()));
      }
    }
    emit(ConfirmNewLocationState());
  }

  Future<void> doctorSort(DoctorSortTyps type) async {
    emit(DoctorSorting());
    final result = await _doctorSortUsecase(type);
    result.fold((left) => emit(GetAllDoctorsError()), (right) {
      doctors = right;
      emit(GetAllDoctorsSuccess(right));
    });
  }

  Future writeAddress(double lat, double lon, {String language = 'en'}) async {
    emit(WritingAddressState());
    String address = await getAddressFromNominatim(
      lat,
      lon,
      language: language,
    );
    emit(WritedAddressState());
    return address;
  }
}
