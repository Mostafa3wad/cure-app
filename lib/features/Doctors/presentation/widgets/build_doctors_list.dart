import 'package:cure_app/core/widgets/doctor_card.dart';
import 'package:cure_app/features/Doctors/domain/entities/doctor_enitiy.dart';
import 'package:cure_app/core/widgets/no_doctors_found_widget.dart';
import 'package:flutter/material.dart';

class BuildDoctorsList extends StatelessWidget {
  const BuildDoctorsList({super.key, required this.doctors});
  final List<DoctorEntity> doctors;
  @override
  Widget build(BuildContext context) {
    if (doctors.isEmpty) {
      return const SliverFillRemaining(
        hasScrollBody: false,
        child: NoDoctorsFoundWidget(),
      );
    }

    return SliverPadding(
      padding: EdgeInsets.fromLTRB(
        16,
        0,
        16,
        MediaQuery.of(context).padding.bottom + 16,
      ),
      sliver: SliverList.separated(
        separatorBuilder: (context, index) => const SizedBox(height: 16),
        itemCount: doctors.length,
        itemBuilder: (context, index) {
          return DoctorCard(
            doctor: doctors[index],
            isFavorite: doctors[index].isFavourite!,
          );
        },
      ),
    );
  }
}
