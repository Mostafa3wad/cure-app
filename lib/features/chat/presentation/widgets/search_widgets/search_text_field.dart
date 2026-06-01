import 'package:flutter/material.dart';

import '../../../../../core/constants/app_assets.dart';
import '../../../../../core/widgets/custom_text_field.dart';

class SearchTextField extends StatelessWidget {
  const SearchTextField({
    super.key,
    required this.searchController,
    required this.onFieldSubmitted,
  });
  final TextEditingController searchController;
  final void Function(String)? onFieldSubmitted;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: CustomTextField(
        hintText: 'Search for chat, doctor',
        controller: searchController,
        prefixIconPath: AppAssets.search,
        onFieldSubmitted: onFieldSubmitted,
      ),
    );
  }
}
