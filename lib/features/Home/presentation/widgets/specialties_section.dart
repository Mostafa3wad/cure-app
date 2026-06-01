import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:cure_app/features/Home/presentation/pages/specialties_page.dart';
import 'package:cure_app/features/Home/presentation/widgets/horizental_specialties_list.dart';
import 'package:flutter/material.dart';

class SpecialtiesSection extends StatelessWidget {
  const SpecialtiesSection({super.key, required this.searchController});
  final TextEditingController searchController;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              Text(
                "Specialties",
                style: AppTextStyles.georgiaSubheading.copyWith(
                  color: Colors.black,
                ),
              ),
              const Spacer(),
              TextButton(
                style: TextButton.styleFrom(padding: EdgeInsets.zero),
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) =>
                          SpecialtiesPage(searchController: searchController),
                    ),
                  );
                },
                child: Text(
                  "View All",
                  style: AppTextStyles.montserratCaption.copyWith(
                    color: AppColours.primarycolor,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 4),
        HorizentalSpecialtiesList(searchController: searchController),
      ],
    );
  }
}
