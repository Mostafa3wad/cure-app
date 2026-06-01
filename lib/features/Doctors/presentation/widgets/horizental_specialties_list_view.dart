import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:cure_app/core/widgets/specialties_container.dart';
import 'package:cure_app/features/Doctors/domain/entities/doctor_enitiy.dart';
import 'package:cure_app/features/Doctors/presentation/view%20model/Doctors%20Cubit/doctors_cubit.dart';
import 'package:cure_app/features/Home/domain/entities/specialty_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:scroll_to_index/scroll_to_index.dart';

class HorizentalSpecialtiesListView extends StatefulWidget {
  const HorizentalSpecialtiesListView({
    super.key,
    required this.specialties,
    this.specialty,
    this.query,
    this.controller,
  });
  final List<SpecialtyEntity> specialties;
  final ValueNotifier<SpecialtyEntity?>? specialty;
  final String? query;
  final PagingController<int, DoctorEntity>? controller;

  @override
  State<HorizentalSpecialtiesListView> createState() =>
      _HorizentalSpecialtiesListViewState();
}

class _HorizentalSpecialtiesListViewState
    extends State<HorizentalSpecialtiesListView> {
  late AutoScrollController scrollController;
  int currentIndex = 0;
  bool _initialSelectionDone = false;

  @override
  void initState() {
    scrollController = AutoScrollController();
    super.initState();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initialSelectionDone && widget.specialties.isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _setInitialSelection();
      });
    }
  }

  void _setInitialSelection() {
    if (widget.specialty?.value == null) {
      // If no specialty is passed, select "All" (index 0)
      setState(() {
        currentIndex = 0;
      });
      _scrollToIndex(0);
    } else {
      final specialtyIndex = widget.specialties.indexWhere(
        (spec) => spec.id == widget.specialty!.value!.id,
      );

      if (specialtyIndex != -1) {
        setState(() {
          currentIndex = specialtyIndex + 1;
        });
        _scrollToIndex(specialtyIndex + 1);
      } else {
        setState(() {
          currentIndex = 0;
        });
        _scrollToIndex(0);
      }
    }

    _initialSelectionDone = true;
  }

  void _scrollToIndex(int index) {
    scrollController.scrollToIndex(
      index,
      duration: const Duration(milliseconds: 400),
      preferPosition: AutoScrollPosition.middle,
    );
  }

  bool _isItemSelected(int index) {
    return index == currentIndex;
  }

  Color _getBackgroundColor(int index) {
    return _isItemSelected(index) ? AppColours.primarycolor : Colors.white;
  }

  Color _getBorderColor(int index) {
    return _isItemSelected(index)
        ? AppColours.primarycolor
        : AppColours.naturalcolor;
  }

  Color _getTextColor(int index) {
    return _isItemSelected(index)
        ? Colors.white
        : AppColours.naturalcolor.shade900;
  }

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      controller: scrollController,
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      separatorBuilder: (context, index) => const SizedBox(width: 8),
      scrollDirection: Axis.horizontal,
      itemBuilder: (context, index) {
        return AutoScrollTag(
          key: ValueKey(index),
          controller: scrollController,
          index: index,
          child: _buildItem(index),
        );
      },
      itemCount: widget.specialties.length + 1,
    );
  }

  Widget _buildItem(int index) {
    if (index == 0) {
      return InkWell(
        splashColor: Colors.transparent,
        onTap: () {
          if (!_isItemSelected(index)) {
            setState(() {
              currentIndex = index;
            });
            _scrollToIndex(index);
            context.read<DoctorsCubit>().getAllDoctors();
            widget.specialty!.value = null;
            widget.controller!.refresh();
          }
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          decoration: BoxDecoration(
            color: _getBackgroundColor(index),
            border: Border.all(color: _getBorderColor(index)),
            borderRadius: BorderRadius.circular(14),
          ),
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
          child: Text(
            "All",
            style: AppTextStyles.montserratButton.copyWith(
              color: _getTextColor(index),
            ),
          ),
        ),
      );
    } else {
      final specialty = widget.specialties[index - 1];
      return InkWell(
        splashColor: Colors.transparent,
        onTap: () {
          if (!_isItemSelected(index)) {
            setState(() {
              currentIndex = index;
            });
            _scrollToIndex(index);
            context.read<DoctorsCubit>().getAllDoctorsInSpecialist(
              specialistID: specialty.id!,
            );
            widget.specialty!.value = widget.specialties[index - 1];
            widget.controller!.refresh();
          }
        },
        child: SpecialistContainer(
          isSelected: _isItemSelected(index),
          iconPath: specialty.emoji,
          title: specialty.title,
          backgroundColor: _getBackgroundColor(index),
          borderColor: _getBorderColor(index),
          textColor: _getTextColor(index),
        ),
      );
    }
  }
}
