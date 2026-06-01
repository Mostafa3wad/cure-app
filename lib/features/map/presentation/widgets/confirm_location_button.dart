import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:cure_app/core/widgets/app_custom_button.dart';
import 'package:cure_app/features/map/presentation/cubit/map_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ConfirmLocationButton extends StatelessWidget {
  const ConfirmLocationButton({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MapCubit, MapState>(
      builder: (context, state) {
        if (state is ConfirmingLocationState) {
          return Positioned(
            bottom: 45,
            child: Container(
              color: Colors.transparent,
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Container(
                width: 396.w,
                height: 48.h,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12.r),
                  color: AppColours.primarycolor,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const CircularProgressIndicator(color: Colors.white),
                    const SizedBox(width: 9),
                    Text(
                      'Confirm location',
                      style: AppTextStyles.montserratButtonMedium.copyWith(
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }
        return Positioned(
          bottom: 45,
          child: Container(
            color: Colors.transparent,
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: AppCustomButton(
              text: 'Confirm location',
              backgroundColor: (state is WritingAddressState)
                  ? AppColours.grey
                  : null,
              textStyle: AppTextStyles.montserratButton.copyWith(
                color: Colors.white,
              ),
              size: Size(396.w, 48.h),
              onPressed: () {
                final cubit = context.read<MapCubit>();
                if (cubit.address!.isNotEmpty) {
                  context.read<MapCubit>().confirmLocation();
                }
              },
            ),
          ),
        );
      },
    );
  }
}
