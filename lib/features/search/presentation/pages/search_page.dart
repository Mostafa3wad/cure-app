import 'package:cure_app/core/di/injection_container.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:cure_app/features/Home/presentation/view%20models/Home%20Cubit/home_cubit.dart';
import 'package:cure_app/features/search/presentation/view%20model/Search%20Cubit/search_cubit.dart';
import 'package:cure_app/features/search/presentation/widgets/search_page_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key, required this.searchController});
  final TextEditingController searchController;
  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  @override
  void initState() {
    context.read<HomeCubit>().getAllSpecialties();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
          'Search',
          style: AppTextStyles.georgiaH3.copyWith(color: Colors.black),
        ),
      ),
      body: BlocProvider(
        create: (context) => sl<SearchCubit>(),
        child: SearchPageBody(searchController: widget.searchController),
      ),
    );
  }
}
