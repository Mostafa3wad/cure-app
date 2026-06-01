part of 'search_cubit.dart';

sealed class SearchState extends Equatable {
  const SearchState();

  @override
  List<Object> get props => [];
}

final class SearchInitial extends SearchState {}

final class GetSearchedDoctorsSuccess extends SearchState {
  final List<DoctorEntity> doctors;

  const GetSearchedDoctorsSuccess({required this.doctors});
}

final class GetSearchedDoctorsLoading extends SearchState {}

final class GetSearchedDoctorsFailure extends SearchState {
  final String message;

  const GetSearchedDoctorsFailure({required this.message});
}

final class GetHistorySuccess extends SearchState {
  final List<HistoryEntity> history;

  const GetHistorySuccess({required this.history});
}

final class GetHistoryLoading extends SearchState {}

final class GetHistoryFailure extends SearchState {
  final String message;

  const GetHistoryFailure({required this.message});
}
