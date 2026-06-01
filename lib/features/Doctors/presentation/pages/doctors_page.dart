import 'package:cure_app/core/network/dio_service.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:cure_app/features/Doctors/presentation/widgets/doctors_page_body.dart';
import 'package:cure_app/features/Home/domain/entities/specialty_entity.dart';
import 'package:cure_app/features/search/data/repo_impl/search_repo_impl.dart';
import 'package:cure_app/features/search/domain/use%20case/get_history_use_case.dart';
import 'package:cure_app/features/search/domain/use%20case/search_use_case.dart';
import 'package:cure_app/features/search/presentation/view%20model/Search%20Cubit/search_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DoctorsPage extends StatefulWidget {
  const DoctorsPage({
    super.key,
    this.specialty,
    required this.searchController,
  });
  final SpecialtyEntity? specialty;
  final TextEditingController searchController;

  @override
  State<DoctorsPage> createState() => _DoctorsPageState();
}

class _DoctorsPageState extends State<DoctorsPage> {
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => SearchCubit(
            SearchUseCase(
              searchRepository: SearchRepoImpl(dioService: DioService()),
            ),
            GetHistoryUseCase(
              searchRepository: SearchRepoImpl(dioService: DioService()),
            ),
          ),
        ),
      ],
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          surfaceTintColor: Colors.white,
          backgroundColor: Colors.white,
          leading: IconButton(
            onPressed: () {
              widget.searchController.text = '';
              Navigator.of(context).pop();
            },
            icon: Icon(Icons.keyboard_arrow_left_rounded, size: 28.sp),
          ),
          centerTitle: true,
          title: Text(
            'Doctors',
            style: AppTextStyles.georgiaH3.copyWith(color: Colors.black),
          ),
        ),
        body: DoctorsPageBody(
          specialty: widget.specialty,
          searchController: widget.searchController,
        ),
      ),
    );
  }
}
