import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

class ReviewTextFormField extends StatelessWidget {
  const ReviewTextFormField({super.key, required this.controller});
  final TextEditingController controller;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      cursorColor: AppColours.naturalcolor.shade700,
      maxLines: 10,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Value is Empty";
        } else {
          return null;
        }
      },
      controller: controller,
      decoration: InputDecoration(
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: AppColours.naturalcolor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: AppColours.naturalcolor),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: AppColours.naturalcolor),
        ),
        hintText: "Write your review",
        hintStyle: AppTextStyles.montserratCaptionMedium.copyWith(
          color: AppColours.naturalcolor.shade700,
        ),
        fillColor: Colors.white,
        filled: true,
      ),
    );
  }
}
