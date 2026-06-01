
import 'package:cure_app/core/constants/route_names.dart';
import 'package:cure_app/core/extenstions/modal_bottom_sheet.dart';
import 'package:cure_app/core/models/user_model.dart';
import 'package:cure_app/features/map/domain/entities/doctor_location_entity.dart';
import 'package:cure_app/features/map/presentation/cubit/map_cubit.dart';
import 'package:cure_app/features/map/presentation/pages/map_sort_doctors.dart';
import 'package:cure_app/features/map/presentation/widgets/location_filter_widget.dart';
import 'package:cure_app/features/map/presentation/widgets/location_show_bottom.dart';
import 'package:flutter/material.dart';
import 'package:cure_app/core/constants/app_assets.dart';
import 'package:cure_app/core/widgets/custom_text_field.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:latlong2/latlong.dart';
import '../../../../core/theme/app_colours.dart';
import '../../../../core/theme/app_text_styles.dart';

class LocationSearchAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const LocationSearchAppBar({
    super.key,
    required this.doctors,
    required this.user,
  });
  final List<DoctorLocationEntity> doctors;
  final UserModel? user;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      leading: const SizedBox(),
      flexibleSpace: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.only(top: 40.h),
              // Top App Bar
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      padding: EdgeInsets.all(8.0.w),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: AppColours.naturalcolor[50]!,
                            spreadRadius: 2,
                            blurRadius: 5,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: const Icon(Icons.arrow_back_ios_new),
                    ),
                  ),
                  Column(
                    children: [
                      Row(
                        children: [
                          Image.asset(
                            AppAssets.iconsAppBarLocationIcon,
                            width: 18.w,
                            height: 18.h,
                            color: AppColours.primarycolor,
                          ),
                          Text(
                            'Your location',
                            style: AppTextStyles.montserratCaption.copyWith(
                              color: AppColours.primarycolor,
                            ),
                          ),
                        ],
                      ),

                      Row(
                        children: [
                          Text(
                            user!.address, // todo: UI show add user location
                            style: AppTextStyles.montserratSmallCaption
                                .copyWith(
                                  color: AppColours.naturalcolor.shade900,
                                ),
                          ),
                          const Icon(
                            Icons.keyboard_arrow_down_rounded,
                            color: AppColours.grey,
                          ),
                        ],
                      ),
                    ],
                  ),
                  CircleAvatar(
                    radius: 21.r,
                    backgroundColor: AppColours.naturalcolor[100],
                    backgroundImage: const AssetImage(
                      'assets/icons/person.png',
                    ),
                    // child: user!.imgUrl.isNotEmpty
                    //     ? ClipOval(
                    //         child: CachedNetworkImage(
                    //           imageUrl:
                    //               '${ApiEndpoints.baseUrl}${user!.imgUrl}',
                    //           width: 58.w,
                    //           height: 58.h,
                    //           fit: BoxFit.cover,
                    //         ),
                    //       )
                    //     : Container(),
                  ),
                ],
              ),
            ),
            // TextField Search
            Padding(
              padding: EdgeInsets.symmetric(vertical: 10.h),
              child: const CustomTextField(
                hintText: 'Search for specialty, doctor',
              ),
            ),
            // Filter Bar
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                LocaionFilterWidget(
                  iconPath: AppAssets.sortVertical,
                  title: 'Sort',
                  onTap: () {
                    final mapCubit = context.read<MapCubit>();
                    context.bottomSheet(
                      context,
                      BlocProvider.value(
                        value: mapCubit,
                        child: const LocationShowBottom(),
                      ),
                    );
                  },
                ),
                LocaionFilterWidget(
                  iconPath: AppAssets.filter,
                  title: 'Filter',
                  onTap: () {},
                ),
                LocaionFilterWidget(
                  iconPath: AppAssets.map,
                  title: 'Map',
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      RouteNames.mapSprt,
                      arguments: MapSortArgs(
                        latLng: LatLng(user!.latitude!, user!.longitude!),
                        doctors: doctors,
                      ),
                    );
                  },
                ),
              ],
            ),
            // Result Count
            Padding(
              padding: EdgeInsets.only(top: 8.h),
              child: Align(
                alignment: AlignmentDirectional.topStart,
                child: Text(
                  '${doctors.length} Results',
                  style: AppTextStyles.georgiaSubheading.copyWith(
                    color: const Color(0XFF1283CF),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(200.h);
}
