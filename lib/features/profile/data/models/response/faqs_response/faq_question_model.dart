class FaqQuestionModel {
  final int id;
  final String question;
  final String answer;

  FaqQuestionModel({
    required this.id,
    required this.question,
    required this.answer,
  });

  factory FaqQuestionModel.fromJson(Map<String, dynamic> json) =>
      FaqQuestionModel(
        id: json['id'] as int,
        question: json['question'] as String,
        answer: json['answer'] as String,
      );
}
