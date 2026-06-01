import 'package:cure_app/core/widgets/search_text_form_field.dart';
import 'package:cure_app/features/Doctors/domain/entities/doctor_enitiy.dart';
import 'package:cure_app/features/search/presentation/view%20model/Search%20Cubit/search_cubit.dart';
import 'package:cure_app/features/search/presentation/widgets/search_page_pagination.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class SearchPageBody extends StatefulWidget {
  const SearchPageBody({super.key, required this.searchController});
  final TextEditingController searchController;

  @override
  State<SearchPageBody> createState() => _SearchPageBodyState();
}

class _SearchPageBodyState extends State<SearchPageBody> {
  late final PagingController<int, DoctorEntity> pagingController;
  final ValueNotifier<String> _currentQuery = ValueNotifier("");
  bool isInitial = true;

  @override
  void initState() {
    super.initState();

    configurePagingController();
  }

  void configurePagingController() {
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
      slivers: [
        SliverToBoxAdapter(
          child: ValueListenableBuilder(
            valueListenable: _currentQuery,
            builder: (context, value, child) {
              return SearchTextFormField(
              onChanged: (value) {
                   _currentQuery.value = value.trim();
                },
                searchController: widget.searchController,
                query: value,
                isEnabled: true,
                currentQuery: _currentQuery,
                pagingController: pagingController,
              );
            },
          ),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: 16)),
        SliverFillRemaining(
          child: SeachPagePagination(
            searchController: widget.searchController,
            currentQuery: _currentQuery,
            pagingController: pagingController,
          ),
        ),
      ],
    );
  }
}
