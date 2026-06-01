import 'package:bloc/bloc.dart';
import 'package:cure_app/features/Doctors/domain/entities/doctor_details_entity.dart';
import 'package:cure_app/features/Doctors/domain/entities/doctor_enitiy.dart';
import 'package:cure_app/features/Favorite/domain/use%20cases/change_favorite_use_case.dart';
import 'package:cure_app/features/Favorite/domain/use%20cases/get_favorite_doctors_use_case.dart';
import 'package:equatable/equatable.dart';

part 'favorite_state.dart';

class FavoriteCubit extends Cubit<FavoriteState> {
  FavoriteCubit(this.getFavoriteDoctorsUseCase, this.changeFavoriteUseCase)
    : super(FavoriteInitial());
  final GetFavoriteDoctorsUseCase getFavoriteDoctorsUseCase;
  final ChangeFavoriteUseCase changeFavoriteUseCase;
  int lastFavoritedItemID = -1;
  getFavoriteDoctors() async {
    if (!isClosed) {
      emit(GetFavoriteDoctorsLoading());
    }
    var response = await getFavoriteDoctorsUseCase.getFavoriteDoctorsUseCase();

    response.fold(
      (failure) {
        if (!isClosed) {
          emit(GetFavoriteDoctorsFailure(message: failure.message));
        }
      },
      (success) {
        if (!isClosed) {
          emit(GetFavoriteDoctorsSuccess(doctors: success));
        }
      },
    );
  }

  changeFavorite({required DoctorDetailsEntity doctor}) async {
    lastFavoritedItemID = doctor.id!;
    if (!isClosed) {
      emit(ChangeFavoriteLoading());
    }
    var response = await changeFavoriteUseCase.changeFavoriteUseCase(
      doctorID: doctor.id!,
    );

    response.fold(
      (failure) {
        if (!isClosed) {
          emit(ChangeFavoriteFailure(message: failure.message));
        }
      },
      (success) {
        if (success == "Added") {
          if (!isClosed) {
            emit(
              AddToFavoriteSuccess(
                DoctorEntity(
                  id: doctor.id,
                  fullName: doctor.fullName,
                  about: doctor.about,
                  imgUrl: doctor.imgUrl,
                  specialityId: null,
                  specialistTitle: null,
                  address: doctor.address,
                  rating: null,
                  distance: null,
                  isFavourite: null,
                  price: null,
                  startDate: null,
                  endDate: null,
                ),
              ),
            );
          }
        } else {
          if (!isClosed) {
            emit(RemoveFromFavoriteSuccess(doctor.id!));
          }
        }
      },
    );
  }
}
