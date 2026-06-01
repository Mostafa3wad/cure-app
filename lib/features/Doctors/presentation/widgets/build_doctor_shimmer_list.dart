import 'package:cure_app/features/Doctors/presentation/widgets/doctor_card_shimmer.dart';
import 'package:flutter/material.dart';

class BuildDoctorShimmerList extends StatelessWidget {
  const BuildDoctorShimmerList({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: EdgeInsets.fromLTRB(
        16,
        0,
        16,
        MediaQuery.of(context).padding.bottom + 16,
      ),
      sliver: SliverList.separated(
        separatorBuilder: (context, index) => const SizedBox(height: 16),
        itemCount: 10,
        itemBuilder: (context, index) {
          return const DoctorCardShimmer();
        },
      ),
    );
  }
}
