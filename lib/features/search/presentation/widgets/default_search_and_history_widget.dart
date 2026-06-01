import 'package:cure_app/core/constants/route_names.dart';
import 'package:cure_app/core/di/injection_container.dart';
import 'package:cure_app/core/helpers/app_local_storage_helper.dart';
import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:cure_app/features/Doctors/domain/entities/doctor_enitiy.dart';
import 'package:cure_app/features/search/presentation/view%20model/Search%20Cubit/search_cubit.dart';
import 'package:cure_app/features/search/presentation/widgets/get_all_specialties_bloc_builder.dart';
import 'package:cure_app/features/search/presentation/widgets/get_history_bloc_builder.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class DefaultSearchAndHistoryWidget extends StatefulWidget {
  const DefaultSearchAndHistoryWidget({
    super.key,
    required this.currentQuery,
    required this.pagingController,
    required this.searchController,
  });
  final ValueNotifier<String> currentQuery;
  final PagingController<int, DoctorEntity> pagingController;
  final TextEditingController searchController;

  @override
  State<DefaultSearchAndHistoryWidget> createState() =>
      _DefaultSearchAndHistoryWidgetState();
}

class _DefaultSearchAndHistoryWidgetState
    extends State<DefaultSearchAndHistoryWidget> {
  late String _location;
  Future<void> _loadUserLocation() async {
    final user = sl<LocalStorageService>().getCachedUser();
    if (!mounted) return;
    setState(() {
      _location = user?.address ?? '';
    });
  }

  @override
  void initState() {
    context.read<SearchCubit>().getHistory();
    super.initState();
    _loadUserLocation();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              Text(
                "Search by your location",
                style: AppTextStyles.montserratButton.copyWith(
                  color: AppColours.textcolor,
                ),
              ),
              const SizedBox(width: 4),
              GestureDetector(
                onTap: () =>
                    Navigator.pushNamed(context, RouteNames.loadingLocation),
                child: Text(
                  _location,
                  style: AppTextStyles.montserratSmallCaption.copyWith(
                    color: AppColours.infocolor,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            "All Specialties",
            style: AppTextStyles.georgiaSubheading.copyWith(
              color: Colors.black,
            ),
          ),
        ),
        const SizedBox(height: 16),
        GetAllSpecialtiesBlocBuilder(searchController: widget.searchController),
        const SizedBox(height: 24),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            "History",
            style: AppTextStyles.georgiaSubheading.copyWith(
              color: Colors.black,
            ),
          ),
        ),
        const SizedBox(height: 16),
        GetHistoryBlocBuilder(widget: widget),
        const SizedBox(height: 16),
      ],
    );
  }
}
