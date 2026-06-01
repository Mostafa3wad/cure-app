import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomTextField extends StatelessWidget {
  final String hintText;
  final String? suffixIconPath;
  final TextEditingController? controller;
  final String? errorText;
  final int? maxLines;
  final bool? autoFocus;
  final bool? isObscureText;
  final double? radius;
  final FocusNode? focusNode;
  final bool readOnly;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final String? prefixIconPath;
  final int? maxLength;
  final String? Function(String? value)? validator;
  final void Function(String? value)? onSave;
  final void Function(String)? onChanged;
  final void Function(String)? onFieldSubmitted;
  final void Function()? suffixIconTap;
  final TextStyle? hintStyle;
  final Widget? suffix;
  final Widget? prefix;
  final List<TextInputFormatter>? inputFormatters;

  const CustomTextField({
    super.key,
    required this.hintText,
    this.suffixIconPath,
    this.controller,
    this.onChanged,
    this.onFieldSubmitted,
    this.isObscureText,
    this.onSave,
    this.errorText,
    this.suffixIconTap,
    this.maxLines,
    this.autoFocus = false,
    this.radius,
    this.validator,
    this.readOnly = false,
    this.keyboardType,
    this.focusNode,
    this.textInputAction,
    this.prefixIconPath,
    this.maxLength,
    this.hintStyle,
    this.suffix,
    this.prefix,
    this.inputFormatters,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      key: key,
      inputFormatters: inputFormatters,
      focusNode: focusNode,
      maxLength: maxLength,
      textInputAction: textInputAction,
      keyboardType: keyboardType,
      obscureText: isObscureText ?? false,
      readOnly: readOnly,
      validator: validator,
      autofocus: autoFocus!,
      maxLines: maxLines ?? 1,
      controller: controller,
      onSaved: (String? value) {
        if (onSave != null) {
          onSave!(value);
        }
      },
      onFieldSubmitted: (String value) {
        if (onFieldSubmitted != null) {
          onFieldSubmitted!(value);
        }
      },
      onChanged: (String value) {
        if (onChanged != null) {
          onChanged!(value);
        }
      },
      decoration: InputDecoration(
        counterText: '',
        prefixIcon:
            prefix ??
            (prefixIconPath != null
                ? Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: SvgPicture.asset(prefixIconPath!),
                  )
                : null),
        filled: true,
        hintText: hintText,
        hintStyle: hintStyle,
        errorText: errorText,
        suffixIcon:
            suffix ??
            (suffixIconPath != null
                ? InkWell(
                    onTap: () {
                      suffixIconTap!();
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(15.0),
                      child: SvgPicture.asset(suffixIconPath!),
                    ),
                  )
                : null),
      ),
    );
  }
}
