import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:cure_app/core/constants/app_assets.dart';
import 'package:cure_app/core/widgets/lottie_error.dart';
import 'package:cure_app/core/widgets/no_internet_lottie.dart';
import 'package:cure_app/features/Doctors/domain/entities/doctor_enitiy.dart';
import 'package:cure_app/features/Doctors/presentation/widgets/build_doctor_shimmer_list.dart';
import 'package:cure_app/features/Favorite/presentation/pages/widgets/empty_favorites.dart';
import 'package:cure_app/features/Favorite/presentation/pages/widgets/not_empty_favorites.dart';
import 'package:cure_app/features/Favorite/presentation/view%20model/Favorite%20Cubit/favorite_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FavoritePage extends StatefulWidget {
  const FavoritePage({super.key});

  @override
  State<FavoritePage> createState() => _FavoritePageState();
}

class _FavoritePageState extends State<FavoritePage> {
  List<DoctorEntity> favoriteDoctors = [];
  ValueNotifier<DoctorEntity?> doctorEntityFavorite = ValueNotifier(null);
  @override
  void initState() {
    context.read<FavoriteCubit>().getFavoriteDoctors();

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        leading: IconButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          icon: Icon(Icons.keyboard_arrow_left_rounded, size: 28.sp),
        ),
        title: Text(
          'Your Favorite',
          style: AppTextStyles.georgiaH3.copyWith(color: Colors.black),
        ),
        centerTitle: true,
      ),
      body: BlocConsumer<FavoriteCubit, FavoriteState>(
        listener: (context, state) {
          if (state is AddToFavoriteSuccess) {
            favoriteDoctors.add(state.doctor);
            // context.read<FavoriteCubit>().getFavoriteDoctors();
          } else if (state is RemoveFromFavoriteSuccess) {
            favoriteDoctors.removeWhere(
              (element) => element.id! == state.doctorID,
            );
            // context.read<FavoriteCubit>().getFavoriteDoctors();
          }
        },
        builder: (context, state) {
          if (state is GetFavoriteDoctorsSuccess) {
            if (state.doctors.isEmpty) {
              favoriteDoctors = [];
              return const EmptyFavorites();
            } else {
              favoriteDoctors = state.doctors;
              return NotEmptyFavorites(
                doctors: (favoriteDoctors.isNotEmpty)
                    ? favoriteDoctors
                    : state.doctors,
              );
            }
          } else if (state is GetFavoriteDoctorsFailure) {
            if (state.message == "Internet" || state.message == "internet") {
              return const NoInternetLottie();
            } else {
              return LottieErrorLarge(
                title: state.message,
                lottieImage: AppAssets.failed,
              );
            }
          } else if (state is AddToFavoriteSuccess ||
              state is RemoveFromFavoriteSuccess) {
            if (favoriteDoctors.isEmpty) {
              return const EmptyFavorites();
            } else {
              return NotEmptyFavorites(doctors: favoriteDoctors);
            }
          } else {
            return const CustomScrollView(slivers: [BuildDoctorShimmerList()]);
          }
        },
        buildWhen: (previous, current) {
          return current is GetFavoriteDoctorsFailure ||
              current is GetFavoriteDoctorsSuccess ||
              current is GetFavoriteDoctorsLoading ||
              current is AddToFavoriteSuccess ||
              current is RemoveFromFavoriteSuccess;
        },
      ),
    );
  }
}
