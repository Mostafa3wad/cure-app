part of 'map_cubit.dart';

sealed class MapState extends Equatable {
  const MapState();

  @override
  List<Object> get props => [];
}

final class MapInitial extends MapState {}

final class MapError extends MapState {
  final String message;
  const MapError({this.message = ''});
  @override
  List<Object> get props => [message];
}

final class GetCurrentLocationSuccess extends MapState {}

final class GetLastAddress extends MapState {}

final class LoadingLastAddress extends MapState {}

final class GetCurrentLocationError extends MapState {}

final class LocationSelected extends MapState {}

final class DoctorSorting extends MapState {}

final class GetAllDoctorsSuccess extends MapState {
  final List<DoctorLocationEntity> doctors;

  const GetAllDoctorsSuccess(this.doctors);
  @override
  List<Object> get props => [doctors];
}

final class WritingAddressState extends MapState {}

final class WritedAddressState extends MapState {}

final class GetAllDoctorsError extends MapState {}

final class ConfirmNewLocationState extends MapState {}
final class ConfirmingLocationState extends MapState {}

final class LocationPermissionError extends MapState {
  final String message;
  const LocationPermissionError({required this.message});
  @override
  List<Object> get props => [message];
}
