import 'package:cure_app/core/constants/app_assets.dart';

class AppConstants {
  static const List<Map<String, String>> countries = [
    {
      'flag': AppAssets.flagEGPIcon,
      'code': '+20',
      'name': 'Egypt',
      'pattern': '4-3-4', // مثال: 0101 234 5678
      'maxLength': '11',
    },
    {
      'flag': AppAssets.flagIndiaIcon,
      'code': '+91',
      'name': 'India',
      'pattern': '5-5', // مثال: 98765 43210
      'maxLength': '10',
    },
    {
      'flag': AppAssets.flagItalyIcon,
      'code': '+39',
      'name': 'Italy',
      'pattern': '3-3-4', // مثال: 320 123 4567
      'maxLength': '10',
    },
    {
      'flag': AppAssets.flagSpainIcon,
      'code': '+34',
      'name': 'Spain',
      'pattern': '3-2-2-2', // مثال: 612 34 56 78
      'maxLength': '9',
    },
  ];

  static const List<String> monthsList = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];
}
