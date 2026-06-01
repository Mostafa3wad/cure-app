class PolicyModel {
  final int id;
  final String title;
  final String content;

  PolicyModel({required this.id, required this.title, required this.content});

  factory PolicyModel.fromJson(Map<String, dynamic> json) => PolicyModel(
    id: json['id'] as int,
    title: json['title'] as String,
    content: json['content'] as String,
  );
}
