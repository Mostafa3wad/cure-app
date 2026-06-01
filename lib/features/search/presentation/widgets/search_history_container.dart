import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:cure_app/features/Doctors/domain/entities/doctor_enitiy.dart';
import 'package:cure_app/features/search/domain/entities/history_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class SearchHistoryContainer extends StatelessWidget {
  const SearchHistoryContainer({
    super.key,
    required this.historyItem,
    required this.currentQuery,
    required this.pagingController,
    required this.searchController,
  });
  final HistoryEntity historyItem;
  final ValueNotifier<String> currentQuery;
  final TextEditingController searchController;

  final PagingController<int, DoctorEntity> pagingController;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        currentQuery.value = historyItem.keyword!;
        searchController.text = historyItem.keyword!;
        pagingController.refresh();
      },
      splashColor: Colors.transparent,
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: AppColours.naturalcolor),
          borderRadius: BorderRadius.circular(14),
        ),
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
        child: Text(
          historyItem.keyword!,
          style: AppTextStyles.montserratButton.copyWith(
            color: AppColours.naturalcolor.shade900,
          ),
        ),
      ),
    );
  }
}
