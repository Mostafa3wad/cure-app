part of 'home_cubit.dart';

sealed class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object> get props => [];
}

final class HomeInitial extends HomeState {}

final class GetAllSpecialtiesSuccess extends HomeState {
  final List<SpecialtyEntity> specialties;

  const GetAllSpecialtiesSuccess({required this.specialties});
  
  @override
  List<Object> get props => [specialties];
}

final class GetAllSpecialtiesLoading extends HomeState {}

final class GetAllSpecialtiesFailure extends HomeState {
  final String message;

  const GetAllSpecialtiesFailure({required this.message});
}
