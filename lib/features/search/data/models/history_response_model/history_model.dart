import 'package:cure_app/features/search/domain/entities/history_entity.dart';

class HistoryModel extends HistoryEntity {
  const HistoryModel({super.id, super.keyword, super.date});

  factory HistoryModel.fromJson(Map<String, dynamic> json) => HistoryModel(
    id: json['id'] as int?,
    keyword: json['keyword'] as String?,
    date: json['date'] == null ? null : DateTime.parse(json['date'] as String),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'keyword': keyword,
    'date': date?.toIso8601String(),
  };

  HistoryEntity toEntity() {
    return HistoryEntity(id: id, date: date, keyword: keyword);
  }
}
