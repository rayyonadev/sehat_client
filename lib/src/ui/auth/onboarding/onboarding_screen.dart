import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:sehat_client/src/app_theme/app_colors.dart';
import 'package:sehat_client/src/app_theme/app_style.dart';
import 'package:sehat_client/src/widget/button_widget.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();

  int currentPage = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Column(
        children: [
          Expanded(
            child: PageView(
              controller: _controller,
              onPageChanged: (index) {
                setState(() {
                  currentPage = index;
                });
              },
              children: [
                buildPage(
                  image: "assets/images/onboarding1.png",
                  title1: "Verified",
                  title2: "professional doctors",
                  desc:
                  "Every phyician is board-certified, peer-reviewed and carefully vetted for your safety",
                ),
                buildPage(
                  image: "assets/images/onboarding2.png",
                  title1: "Premium",
                  title2: "professional healthcare",
                  desc: "World-class facilities, cutting-edge technology and accredit care-all in one place",
                ),
                buildPage(
                  image: "assets/images/onboarding3.png",
                  title1: "Your rewards",
                  title2: "for choosing our care",
                  desc: "Collect Loyalty Points each time you book an appointment or refer friends. Use points to pay for services.",
                ),
              ],
            ),
          ),
          SizedBox(
            height: 8.h,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(3, (index) {
                bool isActive = index == currentPage;
                return AnimatedContainer(
                  duration: Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                  margin: EdgeInsets.symmetric(horizontal: 4.w),
                  height: 8.h,
                  width: isActive ? 27.w : 8.w,
                  decoration: BoxDecoration(
                    color: isActive ? Color(0xFF171A63) : AppColors.btnBgColor,
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                );
              }),
            ),
          ),
          SizedBox(height: 46.h),
          ButtonWidget(
            text: "Next",
            onTap: () {
              if (currentPage < 2) {
                _controller.nextPage(
                  duration: Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                );
              } else {
                context.push('/register');
              }
            },
            btnColor: AppColors.btnColor,
            textColor: AppColors.white,
          ),

          SizedBox(height: 62.h),
        ],
      ),
    );
  }

  Widget buildPage({
    required String image,
    required String title1,
    required String title2,
    required String desc,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 80.h),

        Container(
          margin: EdgeInsets.symmetric(horizontal: 20.w),
          height: 318.h,
          width: 1.sw,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20.r),
            child: Image.asset(image, fit: BoxFit.cover),
          ),
        ),

        SizedBox(height: 44.h),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "$title1 ",
                style: AppStyle.medium36(AppColors.pink),
              ),
              Text(
                title2,
                style: AppStyle.medium36(AppColors.textColor),
              ),
            ],
          ),
        ),
        SizedBox(height: 10.h),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Text(
            desc,
            style: AppStyle.regular18(AppColors.textColor),
          ),
        ),
      ],
    );
  }
}
