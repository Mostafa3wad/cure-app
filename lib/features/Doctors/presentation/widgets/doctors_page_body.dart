import 'package:cure_app/core/logging/app_logger.dart';
import 'package:cure_app/core/constants/app_assets.dart';
import 'package:cure_app/core/widgets/doctor_card.dart';
import 'package:cure_app/core/widgets/lottie_error.dart';
import 'package:cure_app/core/widgets/search_text_form_field.dart';
import 'package:cure_app/features/Doctors/domain/entities/doctor_enitiy.dart';
import 'package:cure_app/features/Doctors/presentation/view%20model/Doctors%20Cubit/doctors_cubit.dart';
import 'package:cure_app/features/Doctors/presentation/widgets/build_doctor_shimmer_list.dart';
import 'package:cure_app/features/Doctors/presentation/widgets/build_doctors_list.dart';
import 'package:cure_app/features/Doctors/presentation/widgets/doctor_card_shimmer.dart';
import 'package:cure_app/features/Doctors/presentation/widgets/horizental_specialties_list_view.dart';
import 'package:cure_app/core/widgets/no_doctors_found_widget.dart';
import 'package:cure_app/features/Doctors/presentation/widgets/shimmer_horizental_specialist_list.dart';
import 'package:cure_app/features/Home/domain/entities/specialty_entity.dart';
import 'package:cure_app/features/Home/presentation/view%20models/Home%20Cubit/home_cubit.dart';
import 'package:cure_app/features/search/presentation/view%20model/Search%20Cubit/search_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class DoctorsPageBody extends StatefulWidget {
  const DoctorsPageBody({
    super.key,
    this.specialty,
    required this.searchController,
  });
  final SpecialtyEntity? specialty;
  final TextEditingController searchController;

  @override
  State<DoctorsPageBody> createState() => _DoctorsPageBodyState();
}

class _DoctorsPageBodyState extends State<DoctorsPageBody> {
  late final PagingController<int, DoctorEntity> pagingController;
  final ValueNotifier<String> _currentQuery = ValueNotifier("");
  bool isInitial = true;
  List<DoctorEntity> cachedDoctors = [];
  late ValueNotifier<SpecialtyEntity?> specialtyNotifier;
  @override
  void initState() {
    super.initState();
    specialtyNotifier = ValueNotifier(widget.specialty);
    context.read<HomeCubit>().getAllSpecialties();
    pagingController = PagingController<int, DoctorEntity>(
      getNextPageKey: (state) {
        if (state.lastPageIsEmpty) return null;
        return (state.nextIntPageKey);
      },
      fetchPage: (pageKey) async {
        if (_currentQuery.value.isEmpty) return [];

        final cubit = context.read<SearchCubit>();
        final response = await cubit.search(
          query: _currentQuery.value,
          pageNumber: pageKey,
          specialityId: specialtyNotifier.value?.id,
        );

        return response.fold(
          (failure) => throw Exception(failure.message),
          (doctors) => doctors,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        // Search Field
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.only(top: 16, bottom: 24),
            child: SearchTextFormField(
              query: _currentQuery.value,
              isEnabled: true,

              searchController: widget.searchController,
              currentQuery: _currentQuery,
              pagingController: pagingController,
            ),
          ),
        ),

        // Specialties List
        BlocBuilder<HomeCubit, HomeState>(
          buildWhen: (previous, current) =>
              current is GetAllSpecialtiesFailure ||
              current is GetAllSpecialtiesLoading ||
              current is GetAllSpecialtiesSuccess,
          builder: (context, state) {
            if (state is GetAllSpecialtiesFailure) {
              return SliverFillRemaining(
                hasScrollBody: false,
                child: LottieErrorLarge(
                  title: state.message,
                  lottieImage: AppAssets.failed,
                ),
              );
            } else if (state is GetAllSpecialtiesSuccess) {
              if (state.specialties.isEmpty) {
                return const SliverFillRemaining(
                  hasScrollBody: false,
                  child: NoDataFoundLottie(
                    title: "No specialties found",
                    message: "There are no Specialties To Display right Now. ",
                  ),
                );
              } else {
                return SliverToBoxAdapter(
                  child: SizedBox(
                    height: 40,
                    child: HorizentalSpecialtiesListView(
                      specialties: state.specialties,
                      specialty: specialtyNotifier,
                      controller: pagingController,
                      query: _currentQuery.value,
                    ),
                  ),
                );
              }
            } else {
              return const SliverToBoxAdapter(
                child: SizedBox(
                  height: 40,
                  child: ShimmerHorizontalSpecialistsList(),
                ),
              );
            }
          },
        ),

        const SliverToBoxAdapter(child: SizedBox(height: 24)),
        ValueListenableBuilder(
          valueListenable: _currentQuery,
          builder: (context, value, child) {
            if (value.isEmpty) {
              return BlocConsumer<HomeCubit, HomeState>(
                listenWhen: (previous, current) {
                  return current is GetAllSpecialtiesSuccess;
                },
                listener: (context, state) {
                  if (state is GetAllSpecialtiesSuccess &&
                      state.specialties.isNotEmpty) {
                    if (specialtyNotifier.value == null ||
                        specialtyNotifier.value!.title == "All") {
                      context.read<DoctorsCubit>().getAllDoctors();
                      AppLogger().info("Fetched all doctors");
                    } else {
                      context.read<DoctorsCubit>().getAllDoctorsInSpecialist(
                        specialistID: specialtyNotifier.value!.id!,
                      );
                    }
                  }
                },
                buildWhen: (previous, current) =>
                    current is GetAllSpecialtiesSuccess,
                builder: (context, specialtyState) {
                  AppLogger().warning("Fetched all doctors");

                  if (specialtyState is GetAllSpecialtiesSuccess &&
                      specialtyState.specialties.isNotEmpty) {
                    return BlocBuilder<DoctorsCubit, DoctorsState>(
                      buildWhen: (previous, current) =>
                          current is GetAllDoctorsFailure ||
                          current is GetAllDoctorsInSpecialistFailure ||
                          current is GetAllDoctorsSuccess ||
                          current is GetAllDoctorsInSpecialistSuccess ||
                          current is GetAllDoctorsLoading ||
                          current is GetAllDoctorsInSpecialistLoading,
                      builder: (context, state) {
                        if (state is GetAllDoctorsFailure) {
                          return SliverFillRemaining(
                            hasScrollBody: false,
                            child: Center(
                              child: LottieErrorLarge(
                                title: state.message,
                                lottieImage: AppAssets.failed,
                              ),
                            ),
                          );
                        } else if (state is GetAllDoctorsInSpecialistFailure) {
                          return SliverFillRemaining(
                            hasScrollBody: false,
                            child: Center(
                              child: LottieErrorLarge(
                                title: state.message,
                                lottieImage: AppAssets.failed,
                              ),
                            ),
                          );
                        } else if (state is GetAllDoctorsSuccess ||
                            state is GetAllDoctorsInSpecialistSuccess) {
                          final doctors = state is GetAllDoctorsSuccess
                              ? state.doctors
                              : (state as GetAllDoctorsInSpecialistSuccess)
                                    .doctors;
                          cachedDoctors = doctors;
                          return BuildDoctorsList(doctors: doctors);
                        } else {
                          return const BuildDoctorShimmerList();
                        }
                      },
                    );
                  } else if (specialtyState is GetAllSpecialtiesSuccess &&
                      specialtyState.specialties.isEmpty) {
                    return const BuildDoctorsList(doctors: []);
                  } else {
                    return const SliverToBoxAdapter(child: SizedBox());
                  }
                },
              );
            } else {
              return SliverFillRemaining(
                child: PagingListener(
                  controller: pagingController,
                  builder: (context, state, fetchNextPage) =>
                      PagedListView<int, DoctorEntity>(
                        state: state,
                        fetchNextPage: fetchNextPage,

                        builderDelegate: PagedChildBuilderDelegate(
                          newPageProgressIndicatorBuilder: (context) {
                            return LoadingAnimationWidget.threeArchedCircle(
                              color: Colors.white,
                              size: 25,
                            );
                          },
                          itemBuilder: (context, item, index) {
                            isInitial = false;
                            return Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: 5,
                                horizontal: 16,
                              ),
                              child: DoctorCard(
                                doctor: item,
                                isFavorite: item.isFavourite!,
                              ),
                            );
                          },
                          firstPageProgressIndicatorBuilder: (_) => Padding(
                            padding: EdgeInsets.fromLTRB(
                              16,
                              0,
                              16,
                              MediaQuery.of(context).padding.bottom + 16,
                            ),
                            child: Column(
                              children: List.generate(
                                10,
                                (index) => const Padding(
                                  padding: EdgeInsets.only(bottom: 16),
                                  child: DoctorCardShimmer(),
                                ),
                              ),
                            ),
                          ),

                          noItemsFoundIndicatorBuilder: (_) {
                            return const NoDoctorsFoundWidget();
                          },
                          newPageErrorIndicatorBuilder: (context) {
                            return const Text("Error");
                          },
                          noMoreItemsIndicatorBuilder: (context) =>
                              const SizedBox(),
                          firstPageErrorIndicatorBuilder: (_) {
                            final error = pagingController.error;
                            String errorMessage = 'Something went wrong';

                            if (error is Exception) {
                              errorMessage = error.toString().replaceFirst(
                                'Exception: ',
                                '',
                              );
                            }
                            return LottieErrorLarge(
                              title: errorMessage,
                              lottieImage: AppAssets.failed,
                            );
                          },
                        ),
                      ),
                ),
              );
            }
          },
        ),
      ],
    );
  }
}
