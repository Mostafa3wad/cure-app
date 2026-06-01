import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:cure_app/core/constants/app_assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class SearchTextFormField extends StatefulWidget {
  const SearchTextFormField({
    super.key,
    required this.isEnabled,
    this.query,
    this.currentQuery,
    this.pagingController,
    required this.searchController,
    this.onChanged,
  });
  final bool isEnabled;
  final ValueNotifier<String>? currentQuery;
  final String? query;
  final PagingController? pagingController;
  final TextEditingController searchController;
  final Function(String)? onChanged;
  @override
  State<SearchTextFormField> createState() => _SearchTextFormFieldState();
}

class _SearchTextFormFieldState extends State<SearchTextFormField> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: SizedBox(
        height: 50.h,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: TextFormField(
                textInputAction: TextInputAction.unspecified,
                onChanged: widget.onChanged,
                cursorColor: Colors.grey,
                enabled: widget.isEnabled,
                controller: widget.searchController,
                decoration: InputDecoration(
                  fillColor: AppColours.naturalcolor.shade50,
                  filled: true,
                  border: borderStates(),
                  errorBorder: borderStates(),
                  focusedBorder: borderStates(),
                  enabledBorder: borderStates(),
                  prefixIconConstraints: BoxConstraints(
                    maxHeight: 44.h,
                    maxWidth: 36.w,
                  ),
                  prefixIcon: Padding(
                    padding: const EdgeInsets.fromLTRB(12, 12, 8, 12),
                    child: Image.asset(AppAssets.iconsSearchIcon),
                  ),
                  hintStyle: AppTextStyles.montserratCaption.copyWith(
                    color: AppColours.naturalcolor.shade700,
                  ),
                  hintText: "Search for specialty, doctor",
                ),
              ),
            ),
            if (widget.isEnabled)
              InkWell(
                onTap: () {
                  if (widget.onChanged == null) {
                    widget.currentQuery!.value = widget.searchController.text
                        .trim();
                  }
                  if (widget.currentQuery?.value.isNotEmpty ?? false) {
                    widget.pagingController!.refresh();
                  }
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    vertical: 4,
                    horizontal: 16,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(10.r),
                      bottomRight: Radius.circular(10.r),
                    ),
                    color: AppColours.primarycolor,
                  ),
                  child: Center(
                    child: Text(
                      "Search",
                      style: AppTextStyles.montserratCaption.copyWith(
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  OutlineInputBorder borderStates() {
    return (widget.isEnabled)
        ? OutlineInputBorder(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(10.r),
              bottomLeft: Radius.circular(10.r),
            ),
            borderSide: BorderSide.none,
          )
        : OutlineInputBorder(
            borderRadius: BorderRadius.circular(10.r),
            borderSide: BorderSide.none,
          );
  }
}
