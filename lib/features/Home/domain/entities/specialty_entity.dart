import 'package:equatable/equatable.dart';

class SpecialtyEntity extends Equatable {
  final int? id;
  final String? title;
  final String? emoji;

  const SpecialtyEntity({
    required this.id,
    required this.title,
    required this.emoji,
  });

  @override
  List<Object?> get props => [id, title, emoji];
}
