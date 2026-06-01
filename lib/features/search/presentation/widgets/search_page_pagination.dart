import 'package:cure_app/core/constants/app_assets.dart';
import 'package:cure_app/core/widgets/doctor_card.dart';
import 'package:cure_app/core/widgets/lottie_error.dart';
import 'package:cure_app/features/Doctors/domain/entities/doctor_enitiy.dart';
import 'package:cure_app/features/Doctors/presentation/widgets/doctor_card_shimmer.dart';
import 'package:cure_app/core/widgets/no_doctors_found_widget.dart';
import 'package:cure_app/features/search/presentation/widgets/default_search_and_history_widget.dart';
import 'package:flutter/material.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class SeachPagePagination extends StatefulWidget {
  const SeachPagePagination({
    super.key,
    required this.pagingController,
    required this.currentQuery,
    required this.searchController,
  });
  final PagingController<int, DoctorEntity> pagingController;
  final ValueNotifier<String> currentQuery;
  final TextEditingController searchController;

  @override
  State<SeachPagePagination> createState() => _SeachPagePaginationState();
}

class _SeachPagePaginationState extends State<SeachPagePagination> {
  bool isInitial = true;

  @override
  Widget build(BuildContext context) {
    return PagingListener(
      controller: widget.pagingController,
      builder: (context, state, fetchNextPage) =>
          PagedListView<int, DoctorEntity>(
            state: state,
            fetchNextPage: fetchNextPage,
            builderDelegate: PagedChildBuilderDelegate(
              newPageProgressIndicatorBuilder: (context) {
                return LoadingAnimationWidget.threeArchedCircle(
                  color: Colors.grey,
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
                    searchController: widget.searchController,
                    doctor: item,
                    isFavorite: item.isFavourite!,
                  ),
                );
              },

              firstPageProgressIndicatorBuilder: (_) {
                if (widget.currentQuery.value.isNotEmpty) {
                  return Padding(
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
                  );
                } else {
                  return const SizedBox();
                }
              },

              noItemsFoundIndicatorBuilder: (_) {
                if (!widget.pagingController.isLoading) {
                  return DefaultSearchAndHistoryWidget(
                    searchController: widget.searchController,
                    currentQuery: widget.currentQuery,
                    pagingController: widget.pagingController,
                  );
                } else {
                  return const NoDoctorsFoundWidget();
                }
              },
              noMoreItemsIndicatorBuilder: (context) => const SizedBox(),
              firstPageErrorIndicatorBuilder: (_) {
                final error = widget.pagingController.error;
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
    );
  }
}
