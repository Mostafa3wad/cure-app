import 'package:cached_network_image/cached_network_image.dart';
import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class SpecialtiesPageItem extends StatelessWidget {
  const SpecialtiesPageItem({
    super.key,
    required this.title,
    required this.iconPath,
  });
  final String title, iconPath;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: AppColours.naturalcolor.shade50,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColours.naturalcolor),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CachedNetworkImage(
            imageUrl: iconPath,
            placeholder: (context, url) => const CircularProgressIndicator(),
            errorWidget: (context, url, error) => const Padding(
              padding: EdgeInsets.all(8.0),
              child: Icon(FontAwesomeIcons.stethoscope, size: 18),
            ),
          ),
          Text(
            title,
            style: AppTextStyles.montserratButton.copyWith(
              color: AppColours.textcolor,
            ),
          ),
        ],
      ),
    );
  }
}
