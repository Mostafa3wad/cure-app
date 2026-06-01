import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:cure_app/core/utils/app_strings.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:dropdown_button2/dropdown_button2.dart';

class BirthdaySelectorsWidget extends StatefulWidget {
  const BirthdaySelectorsWidget({
    super.key,
    required this.selectedDate,
    required this.onDateChanged,
  });
  final DateTime selectedDate;
  final void Function(DateTime) onDateChanged;

  @override
  State<BirthdaySelectorsWidget> createState() =>
      _BirthdaySelectorsWidgetState();
}

class _BirthdaySelectorsWidgetState extends State<BirthdaySelectorsWidget> {
  final List<int> days = List.generate(31, (i) => i + 1);
  final List<int> years = List.generate(100, (i) => DateTime.now().year - i);

  late int selectedDay;
  late int selectedMonth;
  late int selectedYear;

  @override
  void initState() {
    super.initState();
    selectedDay = widget.selectedDate.day;
    selectedMonth = widget.selectedDate.month;
    selectedYear = widget.selectedDate.year;

    if (widget.selectedDate.year == 1) {
      selectedDay = 1;
      selectedMonth = 1;
      selectedYear = DateTime.now().year;
    } else {
      selectedDay = widget.selectedDate.day;
      selectedMonth = widget.selectedDate.month;
      selectedYear = widget.selectedDate.year;
    }
  }

  void _onValueChanged() {
    final newDate = DateTime(selectedYear, selectedMonth, selectedDay);
    widget.onDateChanged(newDate);
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          flex: 3,
          child: _buildDropdown<int>(
            hint: AppStrings.daySelectorHint,
            value: selectedDay,
            items: days,
            onChanged: (value) {
              if (value != null) {
                setState(() => selectedDay = value);
                _onValueChanged();
              }
            },
          ),
        ),
        SizedBox(width: 8.w),
        Expanded(
          flex: 4,
          child: _buildDropdown<int>(
            hint: AppStrings.monthSelectorHint,
            value: selectedMonth,
            items: List.generate(12, (i) => i + 1), // 1 - 12
            onChanged: (value) {
              if (value != null) {
                setState(() => selectedMonth = value);
                _onValueChanged();
              }
            },
          ),
        ),
        SizedBox(width: 8.w),
        Expanded(
          flex: 3,
          child: _buildDropdown<int>(
            hint: AppStrings.yearSelectorHint,
            value: selectedYear,
            items: years,
            onChanged: (value) {
              if (value != null) {
                setState(() => selectedYear = value);
                _onValueChanged();
              }
            },
          ),
        ),
      ],
    );
  }

  Widget _buildDropdown<T>({
    required String hint,
    required T? value,
    required List<T> items,
    required ValueChanged<T?> onChanged,
  }) {
    return DropdownButtonFormField2<T>(
      isExpanded: true,
      value: value,
      onChanged: onChanged,
      decoration: InputDecoration(
        contentPadding: EdgeInsets.symmetric(horizontal: 4.w),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.r),
          borderSide: const BorderSide(color: AppColours.bordercolor),
        ),
      ),
      iconStyleData: const IconStyleData(
        icon: Icon(Icons.keyboard_arrow_down_rounded),
      ),
      dropdownStyleData: DropdownStyleData(
        maxHeight: 200.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8.r),
          color: Colors.white,
        ),
      ),
      buttonStyleData: ButtonStyleData(
        padding: EdgeInsets.symmetric(horizontal: 8.w),
        height: 36.h,
        width: double.infinity,
      ),
      alignment: Alignment.center,
      items: items
          .map(
            (item) => DropdownMenuItem<T>(
              value: item,
              alignment: Alignment.center,
              child: Text(
                item.toString(),
                overflow: TextOverflow.fade,
                style: AppTextStyles.montserratButtonMedium.copyWith(
                  color: AppColours.textcolor,
                  fontSize: 14.sp,
                ),
              ),
            ),
          )
          .toList(),
      hint: Text(
        hint,
        style: AppTextStyles.montserratButtonMedium.copyWith(
          color: AppColours.textcolor,
          fontSize: 14.sp,
        ),
      ),
    );
  }
}
