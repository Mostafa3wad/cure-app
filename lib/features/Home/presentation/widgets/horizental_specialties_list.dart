import 'package:cure_app/core/widgets/no_specialties_lottie_mini.dart';
import 'package:cure_app/core/widgets/specialties_container.dart';
import 'package:cure_app/features/Doctors/presentation/pages/doctors_page.dart';
import 'package:cure_app/features/Home/presentation/view%20models/Home%20Cubit/home_cubit.dart';
import 'package:cure_app/features/Home/presentation/widgets/empty_state_viewer.dart';
import 'package:cure_app/features/Home/presentation/widgets/specialties_container_shimmer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HorizentalSpecialtiesList extends StatefulWidget {
  const HorizentalSpecialtiesList({super.key, required this.searchController});
  final TextEditingController searchController;

  @override
  State<HorizentalSpecialtiesList> createState() =>
      _HorizentalSpecialtiesListState();
}

class _HorizentalSpecialtiesListState extends State<HorizentalSpecialtiesList> {
  int currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      buildWhen: (previous, current) =>
          current is GetAllSpecialtiesFailure ||
          current is GetAllSpecialtiesSuccess ||
          current is GetAllSpecialtiesLoading,
      builder: (context, state) {
        if (state is GetAllSpecialtiesFailure) {
          return const NoSpecialtiesFoundMini(
            title: "No specialties found",
            message: "There are no Specialties To Display right Now. ",
          );
        } else if (state is GetAllSpecialtiesSuccess) {
          return (state.specialties.isEmpty)
              ? EmptyStateViewer(
                  title: "No specialists found",
                  subtitle: "Try again later or refresh to update the list.",
                  iconPath: "assets/icons/empty.svg",
                  onRefresh: () {
                    BlocProvider.of<HomeCubit>(context).getAllSpecialties();
                  },
                )
              : SizedBox(
                  width: MediaQuery.sizeOf(context).width,
                  height: 40,
                  child: ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    separatorBuilder: (context, index) =>
                        const SizedBox(width: 8),
                    scrollDirection: Axis.horizontal,
                    itemCount: state.specialties.take(5).length,
                    itemBuilder: (context, index) {
                      return InkWell(
                        splashColor: Colors.transparent,
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) {
                                return DoctorsPage(
                                  searchController: widget.searchController,
                                  specialty: state.specialties[index],
                                );
                              },
                            ),
                          );
                        },
                        child: SpecialistContainer(
                          title: state.specialties[index].title,
                          iconPath: state.specialties[index].emoji,
                        ),
                      );
                    },
                  ),
                );
        }
        // when state is Loading
        else {
          return SizedBox(
            width: MediaQuery.sizeOf(context).width,
            height: 40,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              separatorBuilder: (context, index) => const SizedBox(width: 8),
              scrollDirection: Axis.horizontal,
              itemCount: 3,
              itemBuilder: (context, index) {
                return const SpecialistContainerShimmer();
              },
            ),
          );
        }
      },
    );
  }
}
