import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

/// Application theme configuration
class AppTheme {
  static final ThemeData lightTheme = ThemeData(
    primarySwatch: Colors.blue,
    scaffoldBackgroundColor: Colors.white,
    brightness: Brightness.light,
    useMaterial3: true,
    fontFamily: 'Montserrat',
    iconTheme: const IconThemeData(color: AppColours.secondarycolor),
    bottomSheetTheme: const BottomSheetThemeData(backgroundColor: Colors.white),
    // AppBar theme
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.white,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: AppTextStyles.montserratH3.copyWith(color: Colors.black),
      iconTheme: const IconThemeData(color: AppColours.secondarycolor),
    ),
    // Input decoration theme for text fields
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColours.naturalcolor[50],
      hintStyle: AppTextStyles.montserratCaption,
      prefixIconColor: AppColours.naturalcolor[700],
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: AppColours.naturalcolor),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: AppColours.naturalcolor[50]!),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(
          color: AppColours.primarycolor,
          width: 1.5,
        ),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
    ),
  );

  static final ThemeData darkTheme = ThemeData(
    primarySwatch: Colors.blue,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: Colors.black,
    useMaterial3: true,
    fontFamily: 'Roboto',
  );
}
