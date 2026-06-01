import 'package:cure_app/features/profile/data/models/response/faqs_response/faq_question_model.dart';

class FaqsResponseModel {
  List<FaqQuestionModel>? data;

  FaqsResponseModel({this.data});

  factory FaqsResponseModel.fromJson(List<dynamic> json) {
    return FaqsResponseModel(
      data: (json).map((e) => FaqQuestionModel.fromJson(e)).toList(),
    );
  }
}
