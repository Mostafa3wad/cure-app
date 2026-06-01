import 'package:cure_app/core/constants/app_assets.dart';
import 'package:cure_app/features/map/presentation/cubit/map_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CurrentLocationButton extends StatelessWidget {
  const CurrentLocationButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 130,
      right: 20,
      child: Container(
        height: 50.h,
        width: 50.h,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(11.r),
        ),
        child: IconButton(
          onPressed: () => context.read<MapCubit>().getCurrentLocation(),
          icon: SvgPicture.asset(AppAssets.currentLocation),
        ),
      ),
    );
  }
}
