import 'package:bloc/bloc.dart';
import 'package:cure_app/features/Doctors/domain/entities/doctor_enitiy.dart';
import 'package:cure_app/features/search/domain/entities/history_entity.dart';
import 'package:cure_app/features/search/domain/use%20case/get_history_use_case.dart';
import 'package:cure_app/features/search/domain/use%20case/search_use_case.dart';
import 'package:equatable/equatable.dart';

part 'search_state.dart';

class SearchCubit extends Cubit<SearchState> {
  SearchCubit(this.searchUseCase, this.historyUseCase) : super(SearchInitial());
  final SearchUseCase searchUseCase;
  final GetHistoryUseCase historyUseCase;
  int? totalPages;

  search({
    required String query,
    required int pageNumber,
    int? pageSize = 10,
    int? specialityId,
    String? gender,
    String? sortBy,
  }) async {
    if (!isClosed) {
      emit(GetSearchedDoctorsLoading());
    }
    var response = await searchUseCase.searchUseCase(
      query: query,
      pageNumber: pageNumber,
      gender: gender,
      pageSize: pageSize,
      sortBy: sortBy,
      specialityId: specialityId,
    );
    response.fold(
      (failure) {
        if (!isClosed) {
          emit(GetSearchedDoctorsFailure(message: failure.message));
        }
      },
      (success) {
        totalPages = (success.length / (pageSize ?? 10)).ceil();
        if (!isClosed) {
          emit(GetSearchedDoctorsSuccess(doctors: success));
        }
      },
    );

    return response;
  }

  getHistory() async {
    if (!isClosed) {
      emit(GetHistoryLoading());
    }
    var response = await historyUseCase.historyUseCase();

    response.fold(
      (failure) {
        if (!isClosed) {
          emit(GetHistoryFailure(message: failure.message));
        }
      },
      (success) {
        if (!isClosed) {
          emit(GetHistorySuccess(history: success));
        }
      },
    );
  }
}
