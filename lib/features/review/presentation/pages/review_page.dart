import 'package:cure_app/core/di/injection_container.dart';
import 'package:cure_app/core/helpers/app_local_storage_helper.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:cure_app/features/Doctors/domain/entities/doctor_details_entity.dart';
import 'package:cure_app/features/Doctors/domain/entities/review_entity.dart';
import 'package:cure_app/features/review/presentation/widgets/review_page_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ReviewPage extends StatefulWidget {
  const ReviewPage({super.key, required this.doctor, required this.reviews});
  final DoctorDetailsEntity doctor;
  final ValueNotifier<List<ReviewEntity>?> reviews;
  @override
  State<ReviewPage> createState() => _ReviewPageState();
}

class _ReviewPageState extends State<ReviewPage> {
  @override
  void initState() {
    getToken();
    super.initState();
  }

  getToken() async {
    await sl<LocalStorageService>().getAccessToken();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.keyboard_arrow_left_rounded, size: 28.sp),
        ),
        title: Text(
          'Review',
          style: AppTextStyles.georgiaH3.copyWith(color: Colors.black),
        ),
        centerTitle: true,
      ),
      body: ReviewPageBody(doctor: widget.doctor, reviews: widget.reviews),
    );
  }
}
