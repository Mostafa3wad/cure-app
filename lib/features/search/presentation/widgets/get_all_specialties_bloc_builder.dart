import 'package:cure_app/core/constants/app_assets.dart';
import 'package:cure_app/core/widgets/lottie_error.dart';
import 'package:cure_app/core/widgets/no_doctors_found_widget.dart';
import 'package:cure_app/core/widgets/shimmer_container.dart';
import 'package:cure_app/core/widgets/specialties_container.dart';
import 'package:cure_app/features/Doctors/presentation/pages/doctors_page.dart';
import 'package:cure_app/features/Home/domain/entities/specialty_entity.dart';
import 'package:cure_app/features/Home/presentation/view%20models/Home%20Cubit/home_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class GetAllSpecialtiesBlocBuilder extends StatelessWidget {
  const GetAllSpecialtiesBlocBuilder({
    super.key,
    required this.searchController,
  });
  final TextEditingController searchController;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        if (state is GetAllSpecialtiesSuccess) {
          if (state.specialties.isEmpty) {
            return const NoDoctorsFoundWidget();
          } else {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Wrap(
                spacing: 8,
                runSpacing: 16,
                children: List.generate(
                  state.specialties.length,
                  (index) => InkWell(
                    splashColor: Colors.transparent,
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => DoctorsPage(
                            searchController: searchController,
                            specialty: SpecialtyEntity(
                              title: state.specialties[index].title,
                              id: state.specialties[index].id,
                              emoji: state.specialties[index].emoji,
                            ),
                          ),
                        ),
                      );
                    },
                    child: SpecialistContainer(
                      iconPath: state.specialties[index].emoji,
                      title: state.specialties[index].title,
                    ),
                  ),
                ),
              ),
            );
          }
        } else if (state is GetAllSpecialtiesFailure) {
          return LottieErrorLarge(
            title: state.message,
            lottieImage: AppAssets.failed,
          );
        } else {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Wrap(
              spacing: 8,
              runSpacing: 16,
              children: List.generate(10, (index) => const ShimmerContainer()),
            ),
          );
        }
      },
    );
  }
}
