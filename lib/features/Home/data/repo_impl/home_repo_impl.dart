import 'package:cure_app/core/error/failures.dart';
import 'package:cure_app/core/network/dio_service.dart';
import 'package:cure_app/features/Home/data/models/specialties_response_model/specialties_response_model.dart';
import 'package:cure_app/features/Home/domain/entities/specialty_entity.dart';
import 'package:cure_app/features/Home/domain/repositories/home_repository.dart';
import 'package:dartz/dartz.dart';

class HomeRepoImpl implements HomeRepository {
  final DioService dioService;

  HomeRepoImpl({required this.dioService});

  @override
  Future<Either<Failure, List<SpecialtyEntity>?>> getAllSpecialties() async {
    try {
      var response = await dioService.get(
        "api/Customer/Specialists/GetAllSpecialists",
      );
      var data = SpecialtiesResponseModel.fromJson(response.data);

      if (data.success!) {
        List<SpecialtyEntity> entities =
            (data.data?.map((e) => e.toEntity()).toList() ?? []);
        return Right(entities);
      } else {
        return Left(ServerFailure(message: data.message!));
      }
    } on Exception catch (e) {
      if (e.toString().contains("SocketException")) {
        return const Left(NetworkFailure(message: "Check Internet Connection"));
      } else {
        return Left(ServerFailure(message: e.toString()));
      }
    }
  }
}
