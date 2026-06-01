import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/utils/app_strings.dart';
import 'package:cure_app/core/extenstions/extenstions.dart';
import 'package:cure_app/core/widgets/app_custom_button.dart';
import 'package:cure_app/core/widgets/app_text_button.dart';
import 'package:cure_app/features/auth/presentation/pages/signin_page.dart';
import 'package:cure_app/features/onboarding/presentation/widgets/onboarding1_widget.dart';
import 'package:cure_app/features/onboarding/presentation/widgets/onboarding2_widget.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final PageController _pageController = PageController();

  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColours.backgroundcolor,
        actions: [
          AppTextButton(
            text: AppStrings.skipbutton,
            textStyle: AppTextStyles.montserratButtonMedium.copyWith(
              color: AppColours.textsecondarycolor,
            ),
            onPressed: () {
              context.pushTo(SigninPage());
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 24.0, horizontal: 16.0),
        child: Column(
          children: [
            SizedBox(
              height: 600.h,
              child: PageView(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() {
                    currentIndex = index;
                  });
                },
                physics: const BouncingScrollPhysics(),
                children: const [Onboarding1Widget(), Onboarding2Widget()],
              ),
            ),
            SmoothPageIndicator(
              controller: _pageController,
              count: 2,
              effect: ExpandingDotsEffect(
                dotHeight: 8.h,
                dotWidth: 8.w,
                activeDotColor: AppColours.primarycolor,
                dotColor: AppColours.bordercolor,
                spacing: 5,
              ),
            ),
            const Spacer(),
            AppCustomButton(
              onPressed: () {
                if (currentIndex == 0) {
                  _pageController.nextPage(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                  );
                } else {
                  context.pushTo(SigninPage());
                }
              },
              text: currentIndex == 0
                  ? AppStrings.nextbutton
                  : AppStrings.getStartedbutton,
              textStyle: AppTextStyles.montserratButtonMedium.copyWith(
                color: AppColours.backgroundcolor,
              ),
              size: Size(396.w, 48.h),
            ),
          ],
        ),
      ),
    );
  }
}
