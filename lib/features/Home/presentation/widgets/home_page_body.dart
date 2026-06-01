import 'package:cure_app/core/network/dio_service.dart';
import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:cure_app/core/constants/app_assets.dart';
import 'package:cure_app/core/widgets/search_text_form_field.dart';
import 'package:cure_app/features/Doctors/presentation/pages/doctors_page.dart';
import 'package:cure_app/features/Doctors/presentation/view%20model/Doctors%20Cubit/doctors_cubit.dart';
import 'package:cure_app/features/Home/data/repo_impl/home_repo_impl.dart';
import 'package:cure_app/features/Home/domain/use%20cases/get_all_specialties_use_case.dart';
import 'package:cure_app/features/Home/presentation/view%20models/Home%20Cubit/home_cubit.dart';
import 'package:cure_app/features/Home/presentation/widgets/nearest_doctor_bloc_builder.dart';
import 'package:cure_app/features/Home/presentation/widgets/specialties_section.dart';
import 'package:cure_app/features/search/presentation/pages/search_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomePageBody extends StatefulWidget {
  const HomePageBody({super.key});
  @override
  State<HomePageBody> createState() => _HomePageBodyState();
}

class _HomePageBodyState extends State<HomePageBody> {
  late TextEditingController searchController;
  late TextEditingController unEnabledTextEditingController;
  @override
  void initState() {
    searchController = TextEditingController(text: "");
    unEnabledTextEditingController = TextEditingController();
    super.initState();
  }

  void _refreshDoctors() {
    context.read<DoctorsCubit>().getNearestDoctors();
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        _refreshDoctors();
      },
      color: AppColours.primarycolor,
      child: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverToBoxAdapter(
            child: InkWell(
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => BlocProvider(
                      create: (context) => HomeCubit(
                        GetAllSpecialtiesUseCase(
                          repo: HomeRepoImpl(dioService: DioService()),
                        ),
                      ),
                      child: SearchPage(searchController: searchController),
                    ),
                  ),
                );
              },
              child: SearchTextFormField(
                isEnabled: false,
                searchController: unEnabledTextEditingController,
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
          SliverToBoxAdapter(
            child: SpecialtiesSection(searchController: searchController),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
              child: Image.asset(AppAssets.imagesOfferCard),
            ),
          ),

          SliverToBoxAdapter(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: [
                      Text(
                        "Doctors near you",
                        style: AppTextStyles.georgiaSubheading.copyWith(
                          color: Colors.black,
                        ),
                      ),
                      const Spacer(),
                      TextButton(
                        style: TextButton.styleFrom(padding: EdgeInsets.zero),
                        onPressed: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) => DoctorsPage(
                                searchController: searchController,
                              ),
                            ),
                          );
                        },
                        child: Text(
                          "View All",
                          style: AppTextStyles.montserratCaption.copyWith(
                            color: AppColours.primarycolor,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 4),
              ],
            ),
          ),
          const NearestDoctorsBlocBuilder(),
        ],
      ),
    );
  }
}
