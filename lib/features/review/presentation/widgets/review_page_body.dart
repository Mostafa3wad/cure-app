import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:cure_app/core/utils/app_dialogs.dart';
import 'package:cure_app/core/widgets/app_custom_button.dart';
import 'package:cure_app/features/Doctors/domain/entities/doctor_details_entity.dart';
import 'package:cure_app/features/Doctors/domain/entities/review_entity.dart';
import 'package:cure_app/features/review/presentation/view%20model/Reviews%20Cubit/reviews_cubit.dart';
import 'package:cure_app/features/review/presentation/widgets/editable_rating_bar.dart';
import 'package:cure_app/features/review/presentation/widgets/review_text_form_field.dart';
import 'package:cure_app/features/review/presentation/widgets/review_success_message.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';

class ReviewPageBody extends StatefulWidget {
  const ReviewPageBody({super.key, required this.doctor, required this.reviews});
  final DoctorDetailsEntity doctor;
  final ValueNotifier<List<ReviewEntity>?> reviews;
  @override
  State<ReviewPageBody> createState() => _ReviewPageBodyState();
}

class _ReviewPageBodyState extends State<ReviewPageBody> {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  late ValueNotifier<num> yourRate;
  late TextEditingController commentController;
  @override
  void initState() {
    commentController = TextEditingController(text: "");
    yourRate = ValueNotifier(0);
    super.initState();
  }

  @override
  void dispose() {
    yourRate.dispose();
    commentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: BlocConsumer<ReviewsCubit, ReviewsState>(
        listener: (context, state) {
          if (state is AddReviewLoading) {
            AppDialogs.showLoadingDialog(context);
          } else if (state is AddReviewFailure) {
            Navigator.pop(context);
            AppDialogs.showErrorDialog(context, message: state.message);
          } else if (state is AddReviewSuccess) {
            widget.reviews.value!.add(state.review);
            Navigator.pop(context);
            
            showDialog(
              context: context,
              builder: (context) {
                return const ReviewSuceessMessage();
              },
            );
          }
        },
        builder: (context, state) {
          return IgnorePointer(
            ignoring: state is AddReviewLoading || state is EditReviewLoading,
            child: Form(
              key: formKey,
              child: CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Your Rate",
                          style: AppTextStyles.georgiaButton.copyWith(
                            color: AppColours.textcolor,
                          ),
                        ),
                        const SizedBox(height: 20),
                        EditableRatingBar(yourRate: yourRate),
                        const SizedBox(height: 56),
                        Text(
                          "Your review",
                          style: AppTextStyles.georgiaSubheading.copyWith(
                            color: AppColours.textcolor,
                          ),
                        ),
                        const SizedBox(height: 20),
                        ReviewTextFormField(controller: commentController),
                      ],
                    ),
                  ),
                  SliverFillRemaining(
                    hasScrollBody: false,
                    child: Padding(
                      padding: EdgeInsets.only(
                        bottom: MediaQuery.of(context).padding.bottom + 8,
                      ),
                      child: Column(
                        children: [
                          const Expanded(child: SizedBox(height: 24)),
                          AppCustomButton(
                            onPressed: () {
                              // showDialog(
                              //   context: context,
                              //   builder: (context) {
                              //     return const ReviewSuceessMessage();
                              //   },
                              // );
                              if (formKey.currentState!.validate() &&
                                  yourRate.value > 0) {
                                context.read<ReviewsCubit>().addReview(
                                  doctorID: widget.doctor.id ?? 1,
                                  rating: yourRate.value,
                                  comment: commentController.text,
                                );
                              } else if (yourRate.value == 0) {
                                Fluttertoast.showToast(
                                  msg: "Please Rate Doctor",
                                  toastLength: Toast.LENGTH_SHORT,
                                  gravity: ToastGravity.BOTTOM,
                                  timeInSecForIosWeb: 1,
                                  backgroundColor: const Color(0xffFFCDD2),
                                  textColor: Colors.black,
                                  fontSize: 16.sp,
                                );
                              }
                            },
                            text: "Send your review",
                            textStyle: AppTextStyles.montserratButtonMedium
                                .copyWith(color: Colors.white),
                            size: Size(MediaQuery.sizeOf(context).width, 44.h),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
