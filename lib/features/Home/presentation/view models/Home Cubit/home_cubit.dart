import 'package:bloc/bloc.dart';
import 'package:cure_app/features/Home/domain/entities/specialty_entity.dart';
import 'package:cure_app/features/Home/domain/use%20cases/get_all_specialties_use_case.dart';
import 'package:equatable/equatable.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  DateTime? lastDate;
  HomeCubit(this._allSpecialtiesUseCase) : super(HomeInitial());

  final GetAllSpecialtiesUseCase _allSpecialtiesUseCase;
  List<SpecialtyEntity> _specialties = [];

  getAllSpecialties() async {
    if (!isClosed && _specialties.isEmpty) {
      emit(GetAllSpecialtiesLoading());
    }
    var response = await _allSpecialtiesUseCase.getAllSpecialtiesUseCase();

    response.fold(
      (failure) {
        if (!isClosed) {
          emit(GetAllSpecialtiesFailure(message: failure.message));
        }
      },
      (success) {
        if (!isClosed) {
          _specialties = success ?? [];
          emit(GetAllSpecialtiesSuccess(specialties: success ?? []));
        }
      },
    );
  }
}
