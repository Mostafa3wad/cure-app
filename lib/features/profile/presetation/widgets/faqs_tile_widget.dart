import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:cure_app/features/profile/domain/entities/faqs_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FaqTile extends StatefulWidget {
  const FaqTile({super.key, required this.faqsQuestions});
  final FaqsEntity faqsQuestions;
  @override
  State<FaqTile> createState() => _FaqTileState();
}

class _FaqTileState extends State<FaqTile> {
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return ExpansionTile(
      expandedCrossAxisAlignment: CrossAxisAlignment.start,
      title: Text(
        widget.faqsQuestions.question,
        style: AppTextStyles.georgiaH3,
      ),
      onExpansionChanged: (value) {
        setState(() {
          isExpanded = value;
        });
      },
      trailing: Icon(
        isExpanded ? Icons.remove_sharp : Icons.add_sharp,
        size: 24.sp,
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
      backgroundColor: AppColours.bordersecondarycolor,
      collapsedBackgroundColor: AppColours.bordersecondarycolor,
      collapsedShape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8.r),
      ),
      childrenPadding: const EdgeInsets.only(
        left: 16.0,
        right: 16.0,
        bottom: 16.0,
      ),
      children: [
        Divider(thickness: 1.h, color: AppColours.naturalcolor),
        const SizedBox(height: 16),
        Text(
          widget.faqsQuestions.answer,
          style: AppTextStyles.montserratButtonMedium.copyWith(
            color: AppColours.naturalcolor,
          ),
        ),
      ],
    );
  }
}
