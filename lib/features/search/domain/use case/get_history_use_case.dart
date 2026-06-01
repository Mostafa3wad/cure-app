import 'package:cure_app/core/error/failures.dart';
import 'package:cure_app/features/search/domain/entities/history_entity.dart';
import 'package:cure_app/features/search/domain/repositories/search_repository.dart';
import 'package:dartz/dartz.dart';

class GetHistoryUseCase {
  final SearchRepository searchRepository;

  GetHistoryUseCase({required this.searchRepository});
  Future<Either<Failure, List<HistoryEntity>>> historyUseCase() async {
    return await searchRepository.getHistory();
  }
}
