import 'package:cure_app/features/profile/domain/entities/faqs_entity.dart';
import 'package:cure_app/features/profile/presetation/widgets/faqs_tile_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FAQsListWidget extends StatelessWidget {
  const FAQsListWidget({super.key, required this.questions});
  final List<FaqsEntity> questions;
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.separated(
        itemBuilder: (context, index) {
          return FaqTile(faqsQuestions: questions[index]);
        },
        separatorBuilder: (context, index) => SizedBox(height: 16.h),
        itemCount: questions.length,
      ),
    );
  }
}
