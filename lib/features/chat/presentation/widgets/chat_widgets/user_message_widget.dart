import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/theme/app_colours.dart';
import '../../../../../core/theme/app_text_styles.dart';

class UserMessage extends StatelessWidget {
  final String text;
  final String time;

  const UserMessage({super.key, required this.text, required this.time});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.7,
        ),
        child: Container(
          decoration: BoxDecoration(
            color: AppColours.naturalcolor[400],
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(10.r),
              topRight: Radius.circular(10.r),
              bottomLeft: Radius.circular(10.r),
            ),
          ),
          padding: const EdgeInsets.all(12),
          child: Text(text, style: AppTextStyles.montserratButton),
        ),
      ),
    );
  }
}
