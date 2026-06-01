import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:cure_app/core/utils/app_strings.dart';
import 'package:flutter/material.dart';

class RememberMeWidget extends StatefulWidget {
  const RememberMeWidget({super.key});

  @override
  State<RememberMeWidget> createState() => _RememberMeWidgetState();
}

class _RememberMeWidgetState extends State<RememberMeWidget> {
  bool isChecked = false;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Checkbox(
          value: isChecked,
          onChanged: (value) {
            setState(() {
              isChecked = value ?? false;
            });
          },
          visualDensity: VisualDensity.compact,
          activeColor: AppColours.primarycolor,
          side: const BorderSide(color: AppColours.primarycolor, width: 2),
        ),
        Text(
          AppStrings.rememberMe,
          style: AppTextStyles.montserratButtonMedium.copyWith(
            color: AppColours.textcolor,
          ),
        ),
      ],
    );
  }
}
