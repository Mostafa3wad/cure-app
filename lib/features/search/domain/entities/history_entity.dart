import 'package:equatable/equatable.dart';

class HistoryEntity extends Equatable {
  final int? id;
  final String? keyword;
  final DateTime? date;

  const HistoryEntity({
    required this.id,
    required this.keyword,
    required this.date,
  });

  @override
  List<Object?> get props => [id, keyword, date];
}
