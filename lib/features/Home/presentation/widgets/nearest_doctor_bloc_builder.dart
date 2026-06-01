import 'package:cure_app/core/constants/app_assets.dart';
import 'package:cure_app/core/widgets/doctor_card.dart';
import 'package:cure_app/core/widgets/location_not_set_lottie.dart';
import 'package:cure_app/core/widgets/lottie_error.dart';
import 'package:cure_app/core/widgets/no_internet_lottie.dart';
import 'package:cure_app/features/Doctors/presentation/view%20model/Doctors%20Cubit/doctors_cubit.dart';
import 'package:cure_app/features/Doctors/presentation/widgets/doctor_card_shimmer.dart';
import 'package:cure_app/core/widgets/no_doctors_found_widget.dart';
import 'package:cure_app/features/Home/presentation/widgets/location_drop_down.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NearestDoctorsBlocBuilder extends StatelessWidget {
  const NearestDoctorsBlocBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<DoctorsCubit, DoctorsState>(
      listener: (context, state) {
        if (state is GetNearestDoctorsFailure &&
            state.message.contains("not set")) {
          showDialog(
            context: context,
            barrierDismissible: false,
            fullscreenDialog: false,
            builder: (myContext) {
              return const Dialog(child: LocationDropDown());
            },
          );
        }
      },
      listenWhen: (previous, current) =>
          current is GetNearestDoctorsFailure ||
          current is GetNearestDoctorsSuccess ||
          current is GetNearestDoctorsLoading,
      buildWhen: (previous, current) =>
          current is GetNearestDoctorsFailure ||
          current is GetNearestDoctorsSuccess ||
          current is GetNearestDoctorsLoading,
      builder: (context, state) {
        if (state is GetNearestDoctorsFailure) {
          return SliverFillRemaining(
            hasScrollBody: false,
            child: (state.message.contains("internet"))
                ? const NoInternetLottie()
                : (state.message.contains("not set"))
                ? const LocationNotSetLottie()
                : LottieErrorLarge(
                    title: state.message,
                    lottieImage: AppAssets.failed,
                  ),
          );
        } else if (state is GetNearestDoctorsSuccess) {
          if (state.doctors.isEmpty) {
            return const SliverFillRemaining(
              hasScrollBody: false,
              child: NoDoctorsFoundWidget(),
            );
          } else {
            if (state is GetNearestDoctorsLoading) {
              return SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                sliver: SliverList.separated(
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 24),
                  itemCount: state.doctors.length,
                  itemBuilder: (context, index) {
                    return DoctorCard(
                      doctor: state.doctors[index],
                      isFavorite: state.doctors[index].isFavourite!,
                    );
                  },
                ),
              );
            }
            return SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              sliver: SliverList.separated(
                separatorBuilder: (context, index) =>
                    const SizedBox(height: 24),
                itemCount: state.doctors.length,
                itemBuilder: (context, index) {
                  return DoctorCard(
                    doctor: state.doctors[index],
                    isFavorite: state.doctors[index].isFavourite!,
                  );
                },
              ),
            );
          }
        }
        return SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          sliver: SliverList.separated(
            separatorBuilder: (context, index) => const SizedBox(height: 24),
            itemCount: 4,
            itemBuilder: (context, index) {
              return const DoctorCardShimmer();
            },
          ),
        );
      },
    );
  }
}
