import 'package:cure_app/features/map/domain/entities/doctor_location_entity.dart';
import 'package:cure_app/features/map/presentation/cubit/map_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../core/theme/app_colours.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/constants/app_assets.dart';

class LocationShowBottom extends StatefulWidget {
  const LocationShowBottom({super.key});

  @override
  State<LocationShowBottom> createState() => _LocationShowBottomState();
}

class _LocationShowBottomState extends State<LocationShowBottom> {
  final List<String> _options = [
    'Most recommended',
    'Price low to high',
    'Price high to low',
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 28),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  SvgPicture.asset(AppAssets.sortVertical),
                  Text(
                    'Sort',
                    style: AppTextStyles.montserratCaption.copyWith(
                      color: AppColours.naturalcolor,
                    ),
                  ),
                ],
              ),
              GestureDetector(
                onTap: () => setState(() {
                  context.read<MapCubit>().selectedIndex = null;
                }),
                child: Text(
                  'Reset',
                  style: AppTextStyles.montserratCaption.copyWith(
                    color: AppColours.primarycolor,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 30),
          _buildOption(0),
          const SizedBox(height: 30),
          // Price low to high
          _buildOption(1),
          const SizedBox(height: 30),
          // Price high to low
          _buildOption(2),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildOption(int index) {
    return GestureDetector(
      onTap: () async {
        await context.read<MapCubit>().doctorSort(DoctorSortTyps.values[index]);
        setState(() => context.read<MapCubit>().selectedIndex = index);
        // ignore: use_build_context_synchronously
        Navigator.pop(context);
      },
      behavior: HitTestBehavior.opaque,
      child: Row(
        children: [
          // Radio Button
          Container(
            width: 22,
            height: 22,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: context.read<MapCubit>().selectedIndex == index
                    ? AppColours.successcolor
                    : Colors.grey.shade400,
                width: 2,
              ),
              color: context.read<MapCubit>().selectedIndex == index
                  ? AppColours.successcolor
                  : null,
            ),
            child: context.read<MapCubit>().selectedIndex == index
                ? const Icon(Icons.done, size: 15, color: Colors.white)
                : null,
          ),
          const SizedBox(width: 12),
          Text(_options[index], style: AppTextStyles.montserratButton),
        ],
      ),
    );
  }
}
