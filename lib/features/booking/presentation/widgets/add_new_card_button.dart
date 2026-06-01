import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/features/payment/presentation/pages/add_new_card_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';

class AddNewCardButton extends StatelessWidget {
  const AddNewCardButton({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) {
              return const AddNewCardPage();
            },
          ),
        );
      },
      child: Center(
        child: SizedBox(
          width: 364.w,
          height: 60.h,
          child: DottedBorder(
            options: RoundedRectDottedBorderOptions(
              radius: Radius.circular(12.r),
              color: AppColours.infocolor,
              dashPattern: [10, 5],
              strokeWidth: 2,
              padding: const EdgeInsets.all(16),
            ),
            child: Center(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.add, color: Colors.blue),
                  const SizedBox(width: 5),
                  Text(
                    'Add new card',
                    style: AppTextStyles.montserratButton.copyWith(
                      color: AppColours.infocolor,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
