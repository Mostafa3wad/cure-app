import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:cure_app/core/utils/app_constants.dart';
import 'package:cure_app/core/utils/app_strings.dart';
import 'package:cure_app/core/utils/validators.dart';
import 'package:cure_app/core/widgets/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class PhoneNumberTextFieldWidget extends StatefulWidget {
  const PhoneNumberTextFieldWidget({
    super.key,
    this.hint,
    required this.controller,
  });

  final String? hint;
  final TextEditingController controller;

  @override
  State<PhoneNumberTextFieldWidget> createState() =>
      _PhoneNumberTextFieldWidgetState();
}

class _PhoneNumberTextFieldWidgetState
    extends State<PhoneNumberTextFieldWidget> {
  final FocusNode _focusNode = FocusNode();
  bool isMenuOpen = false;

  String _selectedFlag = AppConstants.countries[0]['flag']!;
  String _selectedCode = AppConstants.countries[0]['code']!;
  String _maxDigits = AppConstants.countries[0]['maxLength']!;
  final GlobalKey _flagKey = GlobalKey();

  String get selectedCode => _selectedCode;

  String getRawNumber() {
    return widget.controller.text.replaceAll(' ', '').trim();
  }

  void _showCountryMenu() async {
    setState(() => isMenuOpen = true);
    final renderBox = _flagKey.currentContext!.findRenderObject() as RenderBox;
    final offset = renderBox.localToGlobal(Offset.zero);
    final position = RelativeRect.fromLTRB(
      offset.dx,
      offset.dy + renderBox.size.height,
      offset.dx + renderBox.size.width,
      0,
    );

    final selected = await showMenu<Map<String, String>>(
      context: context,
      position: position,
      color: AppColours.backgroundcolor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      items: AppConstants.countries.map((country) {
        return PopupMenuItem<Map<String, String>>(
          value: country,
          child: Row(
            children: [
              SvgPicture.asset(country['flag']!, width: 24.w, height: 24.h),
              SizedBox(width: 12.w),
              Text(
                country['name']!,
                style: AppTextStyles.montserratButtonMedium,
              ),
            ],
          ),
        );
      }).toList(),
    );

    setState(() => isMenuOpen = false);

    if (selected != null) {
      setState(() {
        _selectedFlag = selected['flag']!;
        _selectedCode = selected['code']!;
        _maxDigits = selected['maxLength']!;
        widget.controller.clear();
        FocusScope.of(context).unfocus();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return CustomTextField(
      controller: widget.controller,
      focusNode: _focusNode,
      validator: (value) => Validators.validatePhone(value),
      maxLength: int.parse(_maxDigits),
      hintText: widget.hint ?? AppStrings.phoneNumberhint,
      keyboardType: TextInputType.phone,
      prefix: InkWell(
        key: _flagKey,
        onTap: _showCountryMenu,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(width: 12.w),
            SvgPicture.asset(_selectedFlag, width: 24.w, height: 24.h),
            Icon(
              isMenuOpen ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
              color: AppColours.naturalcolor,
            ),
            SizedBox(width: 8.w),
          ],
        ),
      ),
      hintStyle: AppTextStyles.montserratButtonMedium.copyWith(
        color: AppColours.naturalcolor,
      ),
    );
  }
}
