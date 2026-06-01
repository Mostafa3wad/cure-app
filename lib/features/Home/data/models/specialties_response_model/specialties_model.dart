import 'package:cure_app/features/Home/domain/entities/specialty_entity.dart';

class SpecialtiesModel extends SpecialtyEntity {
  const SpecialtiesModel({
    required super.id,
    required super.title,
    required super.emoji,
  });

  factory SpecialtiesModel.fromJson(Map<String, dynamic> json) {
    return SpecialtiesModel(
      id: json['id'] as int?,
      title: json['title'] as String?,
      emoji: json['emoji'] as String?, // ✅ Added emoji
    );
  }

  Map<String, dynamic> toJson() => {'id': id, 'title': title, 'emoji': emoji};

  SpecialtyEntity toEntity() {
    return SpecialtyEntity(id: id, title: title, emoji: emoji);
  }
}
