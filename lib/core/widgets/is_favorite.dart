import 'package:cure_app/core/theme/app_colours.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class IsFavorite extends StatefulWidget {
  const IsFavorite({
    super.key,
    required this.isFavorite,
    required this.onPressed,
  });
  final bool isFavorite;
  final VoidCallback onPressed;
  @override
  State<IsFavorite> createState() => _IsFavoriteState();
}

class _IsFavoriteState extends State<IsFavorite> {
  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 500),
      child: IconButton(
        padding: EdgeInsets.zero,
        onPressed: widget.onPressed,
        iconSize: 24.r,
        icon: Icon(
          widget.isFavorite ? Icons.favorite : Icons.favorite_border,
          color: widget.isFavorite ? AppColours.errorcolor : Colors.black,
        ),
      ),
    );
  }
}
