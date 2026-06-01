part of 'favorite_cubit.dart';

sealed class FavoriteState extends Equatable {
  const FavoriteState();

  @override
  List<Object> get props => [];
}

final class FavoriteInitial extends FavoriteState {}

final class GetFavoriteDoctorsSuccess extends FavoriteState {
  final List<DoctorEntity> doctors;

  const GetFavoriteDoctorsSuccess({required this.doctors});
}

final class GetFavoriteDoctorsLoading extends FavoriteState {}

final class GetFavoriteDoctorsFailure extends FavoriteState {
  final String message;

  const GetFavoriteDoctorsFailure({required this.message});
}

final class AddToFavoriteSuccess extends FavoriteState {
  final DoctorEntity doctor;
  const AddToFavoriteSuccess(this.doctor);
}

final class ChangeFavoriteLoading extends FavoriteState {}

final class ChangeFavoriteFailure extends FavoriteState {
  final String message;

  const ChangeFavoriteFailure({required this.message});
}

final class RemoveFromFavoriteSuccess extends FavoriteState {
  final int doctorID;

  const RemoveFromFavoriteSuccess(this.doctorID);
}
