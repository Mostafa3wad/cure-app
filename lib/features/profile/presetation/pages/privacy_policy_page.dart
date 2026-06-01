import 'package:cure_app/core/di/injection_container.dart';
import 'package:cure_app/core/extenstions/extenstions.dart';
import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:cure_app/features/profile/presetation/cubit/profile_cubit.dart';
import 'package:cure_app/features/profile/presetation/widgets/privcy_policy_header_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PrivacyPolicyPage extends StatefulWidget {
  const PrivacyPolicyPage({super.key});

  @override
  State<PrivacyPolicyPage> createState() => _PrivacyPolicyPageState();
}

class _PrivacyPolicyPageState extends State<PrivacyPolicyPage> {
  final ProfileCubit _profileCubit = sl<ProfileCubit>();

  @override
  void initState() {
    super.initState();
    _profileCubit.getPolicy();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _profileCubit,
      child: Scaffold(
        appBar: AppBar(
          title: Text('Privacy Policy', style: AppTextStyles.georgiaH3),
          centerTitle: true,
          backgroundColor: AppColours.backgroundcolor,
          leading: IconButton(
            icon: Icon(Icons.arrow_back_ios_new_rounded, size: 24.sp),
            onPressed: () => context.pop(),
          ),
        ),
        body: BlocBuilder<ProfileCubit, ProfileState>(
          builder: (context, state) {
            if (state is GetPolicyState) {
              if (state.isLoading) {
                return const Center(
                  child: CircularProgressIndicator(
                    color: AppColours.primarycolor,
                  ),
                );
              } else if (state.data != null) {
                return Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      const PrivcyPolicyHeaderWidget(),
                      Expanded(
                        child: ListView.separated(
                          itemBuilder: (context, index) {
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  state.data?[index].title ?? '',
                                  style: AppTextStyles.georgiaH3.copyWith(
                                    color: AppColours.textcolor,
                                  ),
                                ),
                                SizedBox(height: 10.h),
                                Text(
                                  state.data?[index].content ?? '',
                                  style: AppTextStyles.montserratButtonMedium
                                      .copyWith(
                                        color: AppColours.textsecondarycolor,
                                      ),
                                ),
                              ],
                            );
                          },
                          separatorBuilder: (context, index) =>
                              SizedBox(height: 16.h),
                          itemCount: state.data?.length ?? 0,
                        ),
                      ),
                    ],
                  ),
                );
              } else if (state.errorMessage != null) {
                return const Center(
                  child: CircularProgressIndicator(
                    color: AppColours.primarycolor,
                  ),
                );
              } else {
                return Column(
                  children: [
                    const PrivcyPolicyHeaderWidget(),
                    Center(
                      child: Text('No Data', style: AppTextStyles.georgiaH3),
                    ),
                  ],
                );
              }
            } else {
              return const Center(
                child: CircularProgressIndicator(
                  color: AppColours.primarycolor,
                ),
              );
            }
          },
        ),
      ),
    );
  }
}
