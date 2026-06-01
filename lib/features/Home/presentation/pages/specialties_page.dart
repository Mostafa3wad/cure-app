import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:cure_app/core/constants/app_assets.dart';
import 'package:cure_app/features/Doctors/presentation/pages/doctors_page.dart';
import 'package:cure_app/features/Home/domain/entities/specialty_entity.dart';
import 'package:cure_app/features/Home/presentation/view%20models/Home%20Cubit/home_cubit.dart';
import 'package:cure_app/core/widgets/error_viewer.dart';
import 'package:cure_app/features/Home/presentation/widgets/specialties_page_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

class SpecialtiesPage extends StatefulWidget {
  const SpecialtiesPage({super.key, required this.searchController});
  final TextEditingController searchController;

  @override
  State<SpecialtiesPage> createState() => _SpecialtiesPageState();
}

class _SpecialtiesPageState extends State<SpecialtiesPage> {
  @override
  void initState() {
    super.initState();
    context.read<HomeCubit>().getAllSpecialties();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Icon(Icons.keyboard_arrow_left_rounded, size: 28.sp),
        ),
        title: Text(
          'Specialties',
          style: AppTextStyles.georgiaH3.copyWith(color: Colors.black),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        child: BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) {
            if (state is GetAllSpecialtiesFailure) {
              return Center(child: ErrorViewer(title: state.message));
            } else if (state is GetAllSpecialtiesSuccess) {
              return _buildSpecialtiesList(state.specialties);
            } else {
              return _buildShimmerGrid();
            }
          },
        ),
      ),
    );
  }

  Widget _buildSpecialtiesList(List<SpecialtyEntity> specialties) {
    if (specialties.isEmpty) {
      return const Center(
        child: ErrorViewer(
          title: "No specialties found",
          message: "There are no specialties available at the moment.",
        ),
      );
    }

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Wrap(
        spacing: 16,
        runSpacing: 16,
        children: List.generate(
          specialties.length,
          (index) => InkWell(
            splashColor: Colors.transparent,
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => DoctorsPage(
                    specialty: specialties[index],
                    searchController: widget.searchController,
                  ),
                ),
              );
            },
            child: SpecialtiesPageItem(
              title: specialties[index].title ?? "",
              iconPath:
                  specialties[index].emoji ??
                  AppAssets.iconsGeneralPractitioner,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildShimmerGrid() {
    return Shimmer.fromColors(
      baseColor: AppColours.bordercolor.withValues(alpha: 0.3),
      highlightColor: Colors.white.withValues(alpha: 0.6),
      child: Wrap(
        spacing: 16,
        runSpacing: 16,
        children: List.generate(
          10,
          (index) => Container(
            width: 90.w,
            height: 90.h,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColours.bordercolor),
            ),
          ),
        ),
      ),
    );
  }
}
