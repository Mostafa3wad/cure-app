import 'package:cure_app/core/network/dio_service.dart';
import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:cure_app/core/widgets/app_custom_button.dart';
import 'package:cure_app/features/Doctors/presentation/view%20model/Doctors%20Cubit/doctors_cubit.dart';
import 'package:cure_app/features/Doctors/presentation/widgets/doctor_details_nav_bar_shimmer.dart';
import 'package:cure_app/features/booking/data/repo_impl/booking_repo_impl.dart';
import 'package:cure_app/features/booking/domain/use%20cases/cancel_appointment_use_case.dart';
import 'package:cure_app/features/booking/domain/use%20cases/create_booking_use_case.dart';
import 'package:cure_app/features/booking/domain/use%20cases/get_available_slots_use_case.dart';
import 'package:cure_app/features/booking/domain/use%20cases/rescheduled_booking_use_case.dart';
import 'package:cure_app/features/booking/domain/use%20cases/search_booking_use_case.dart';
import 'package:cure_app/features/booking/presentation/pages/book_appointment.dart';
import 'package:cure_app/features/booking/presentation/view%20model/Booking%20Cubit/booking_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DoctorDetailsNavBar extends StatelessWidget {
  const DoctorDetailsNavBar({
    super.key,
    required this.isFavorite,
    this.customButton,
  });
  final bool isFavorite;
  final Widget? customButton;
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DoctorsCubit, DoctorsState>(
      buildWhen: (previous, current) =>
          current is GetDoctorDetailsFailure ||
          current is GetDoctorDetailsLoading ||
          current is GetDoctorDetailsSuccess,
      builder: (context, state) {
        if (state is GetDoctorDetailsSuccess) {
          return Padding(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).padding.bottom,
            ),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    blurRadius: 10,
                    offset: const Offset(0, 1),
                    color: Colors.black.withAlpha((0.16 * 255).round()),
                  ),
                ],
              ),
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 8),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      Text(
                        "Price",
                        style: AppTextStyles.montserratH3Medium.copyWith(
                          color: AppColours.textcolor,
                        ),
                      ),
                      Text(
                        r"\hour",
                        style: AppTextStyles.montserratSmallCaption.copyWith(
                          color: AppColours.naturalcolor.shade700,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        " ${state.doctor.pricePerHour}"
                        r"$",
                        style: AppTextStyles.montserratButtonMedium.copyWith(
                          color: AppColours.errorcolor,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  customButton == null
                      ? AppCustomButton(
                          size: Size(MediaQuery.sizeOf(context).width, 44.h),
                          onPressed: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (context) {
                                  return MultiBlocProvider(
                                    providers: [
                                      BlocProvider(
                                        create: (context) => BookingCubit(
                                          CreateBookingUseCase(
                                            repo: BookingRepoImpl(
                                              dioService: DioService(),
                                            ),
                                          ),
                                          SearchBookingUseCase(
                                            repo: BookingRepoImpl(
                                              dioService: DioService(),
                                            ),
                                          ),
                                          GetAvailableSlotsUseCase(
                                            repo: BookingRepoImpl(
                                              dioService: DioService(),
                                            ),
                                          ),
                                          CancelAppointmentUseCase(
                                            repo: BookingRepoImpl(
                                              dioService: DioService(),
                                            ),
                                          ),
                                          RescheduleBookingUseCase(
                                            repo: BookingRepoImpl(
                                              dioService: DioService(),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                    child: BookAppointment(
                                      doctor: state.doctor,
                                      isFavorite: isFavorite,
                                    ),
                                  );
                                },
                              ),
                            );
                          },
                          text: "Book Appointment",
                          textStyle: AppTextStyles.montserratButtonMedium
                              .copyWith(color: Colors.white),
                        )
                      : customButton!,
                ],
              ),
            ),
          );
        } else if (state is GetDoctorDetailsFailure) {
          return const SizedBox();
        } else {
          return const DoctorDetailsNavBarShimmer();
        }
      },
    );
  }
}
