import 'package:cure_app/core/di/injection_container.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:cure_app/core/constants/app_assets.dart';
import 'package:cure_app/features/Doctors/presentation/view%20model/Doctors%20Cubit/doctors_cubit.dart';
import 'package:cure_app/features/Doctors/presentation/widgets/doctor_details_body.dart';
import 'package:cure_app/features/Doctors/presentation/widgets/doctor_details_nav_bar.dart';
import 'package:cure_app/features/Doctors/presentation/widgets/doctor_details_start_chat.dart';
import 'package:cure_app/features/chat/presentation/cubit/chat_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class DoctorDetails extends StatefulWidget {
  const DoctorDetails({
    super.key,
    required this.doctorID,
    required this.isFavorite,
  });
  final int doctorID;
  final bool isFavorite;

  @override
  State<DoctorDetails> createState() => _DoctorDetailsState();
}

class _DoctorDetailsState extends State<DoctorDetails> {
  @override
  void initState() {
    context.read<DoctorsCubit>().getDoctorDetails(doctorID: widget.doctorID);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: DoctorDetailsNavBar(isFavorite: widget.isFavorite),
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        leading: IconButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          icon: Icon(Icons.keyboard_arrow_left_rounded, size: 28.sp),
        ),
        title: Text(
          'Doctor Details',
          style: AppTextStyles.georgiaH3.copyWith(color: Colors.black),
        ),
        centerTitle: true,
        actions: [
          BlocBuilder<DoctorsCubit, DoctorsState>(
            builder: (context, state) {
              if (state is GetDoctorDetailsSuccess) {
                return BlocProvider(
                  create: (context) => sl<ChatCubit>(),
                  child: DoctorDetailsStartChat(
                    doctorID: state.doctor.userId!,
                    image: state.doctor.imgUrl!,
                    name: state.doctor.fullName!,
                  ),
                );
              } else {
                return IconButton(
                  onPressed: () {},
                  icon: SvgPicture.asset(
                    AppAssets.iconsChatIcon,
                    colorFilter: const ColorFilter.mode(
                      Colors.black,
                      BlendMode.srcIn,
                    ),
                  ),
                );
              }
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: DoctorDetailsBody(
          doctorID: widget.doctorID,
          isFavorite: widget.isFavorite,
        ),
      ),
    );
  }
}
