import 'package:bloc/bloc.dart';
import 'package:cure_app/features/Doctors/domain/entities/doctor_details_entity.dart';
import 'package:cure_app/features/Doctors/domain/entities/doctor_enitiy.dart';
import 'package:cure_app/features/Doctors/domain/use%20cases/get_all_doctors_in_specialist_use_case.dart';
import 'package:cure_app/features/Doctors/domain/use%20cases/get_all_doctors_use_case.dart';
import 'package:cure_app/features/Doctors/domain/use%20cases/get_doctor_details_use_case.dart';
import 'package:cure_app/features/Doctors/domain/use%20cases/get_nearest_doctors_use_case.dart';
import 'package:equatable/equatable.dart';

part 'doctors_state.dart';

class DoctorsCubit extends Cubit<DoctorsState> {
  DoctorsCubit(
    this.allDoctorsInSpecialistUseCase,
    this.allDoctorsUseCase,
    this.getNearestDoctorsUseCase,
    this.getDoctorDetailsUseCase,
  ) : super(DoctorsInitial());
  final GetAllDoctorsInSpecialistUseCase allDoctorsInSpecialistUseCase;
  final GetAllDoctorsUseCase allDoctorsUseCase;
  final GetNearestDoctorsUseCase getNearestDoctorsUseCase;
  final GetDoctorDetailsUseCase getDoctorDetailsUseCase;

  getAllDoctors() async {
    if (!isClosed) {
      emit(GetAllDoctorsLoading());
    }
    var response = await allDoctorsUseCase.getAllDoctorsUseCase();

    response.fold(
      (failure) {
        if (!isClosed) {
          emit(GetAllDoctorsFailure(message: failure.message));
        }
      },
      (success) {
        if (!isClosed) {
          emit(GetAllDoctorsSuccess(doctors: success ?? []));
        }
      },
    );
  }

  getNearestDoctors() async {
    emit(GetNearestDoctorsLoading());
    var response = await getNearestDoctorsUseCase.getNearestDoctorsUseCase();

    response.fold(
      (failure) {
        if (!isClosed) {
          emit(GetNearestDoctorsFailure(message: failure.message));
        }
      },
      (success) {
        if (!isClosed) {
          emit(GetNearestDoctorsSuccess(doctors: success ?? []));
        }
      },
    );
  }

  getAllDoctorsInSpecialist({required int specialistID}) async {
    if (!isClosed) {
      emit(GetAllDoctorsInSpecialistLoading());
    }
    var response = await allDoctorsInSpecialistUseCase
        .getAllDoctorsInSpecialistUseCase(specialistID: specialistID);

    response.fold(
      (failure) {
        if (!isClosed) {
          emit(GetAllDoctorsInSpecialistFailure(message: failure.message));
        }
      },
      (success) {
        if (!isClosed) {
          emit(GetAllDoctorsInSpecialistSuccess(doctors: success ?? []));
        }
      },
    );
  }

  getDoctorDetails({required int doctorID}) async {
    if (!isClosed) {
      emit(GetDoctorDetailsLoading());
    }
    var response = await getDoctorDetailsUseCase.getDoctorDetails(
      doctorID: doctorID,
    );

    response.fold(
      (failure) {
        if (!isClosed) {
          emit(GetDoctorDetailsFailure(message: failure.message));
        }
      },
      (success) {
        if (!isClosed) {
          emit(GetDoctorDetailsSuccess(doctor: success));
        }
      },
    );
  }
}
