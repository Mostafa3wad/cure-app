import 'package:cure_app/core/widgets/no_specialties_lottie_mini.dart';
import 'package:cure_app/core/widgets/shimmer_container.dart';
import 'package:cure_app/features/search/domain/entities/history_entity.dart';
import 'package:cure_app/features/search/presentation/view%20model/Search%20Cubit/search_cubit.dart';
import 'package:cure_app/features/search/presentation/widgets/default_search_and_history_widget.dart';
import 'package:cure_app/features/search/presentation/widgets/no_history_found.dart';
import 'package:cure_app/features/search/presentation/widgets/search_history_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class GetHistoryBlocBuilder extends StatelessWidget {
  const GetHistoryBlocBuilder({super.key, required this.widget});

  final DefaultSearchAndHistoryWidget widget;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SearchCubit, SearchState>(
      buildWhen: (previous, current) {
        return current is GetHistoryFailure ||
            current is GetHistoryLoading ||
            current is GetHistorySuccess;
      },
      builder: (context, state) {
        if (state is GetHistorySuccess) {
          if (state.history.isEmpty) {
            return const NoHistoryFoundWidget();
          } else {
            List<HistoryEntity> notEmptyHistory = state.history
                .where(
                  (element) =>
                      element.keyword != null && element.keyword!.isNotEmpty,
                )
                .toList();
            if (notEmptyHistory.isNotEmpty) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Wrap(
                  spacing: 8,
                  runSpacing: 16,
                  children: List.generate(
                    notEmptyHistory.length,
                    (index) => SearchHistoryContainer(
                      searchController: widget.searchController,
                      currentQuery: widget.currentQuery,
                      pagingController: widget.pagingController,
                      historyItem: notEmptyHistory[index],
                    ),
                  ),
                ),
              );
            } else {
              return const NoHistoryFoundWidget();
            }
          }
        } else if (state is GetHistoryFailure) {
          return const NoSpecialtiesFoundMini(title: "No History Yet");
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
