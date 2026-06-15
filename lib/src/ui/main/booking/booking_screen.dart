import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:sehat_client/src/app_theme/app_colors.dart';
import 'package:sehat_client/src/app_theme/app_style.dart';
import '../../../app_theme/app_icons.dart';

class BookingScreen extends StatefulWidget {
  const BookingScreen({super.key});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  int selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteBg,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: AppColors.white,
        elevation: 0,
        title: Text(
          "My bookings",
          style: AppStyle.medium16(AppColors.textColor),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          children: [
            SizedBox(height: 12.h),
            bookingTabBar(),
            SizedBox(height: 20.h),
            Expanded(
              child: selectedTab == 0
                  ? upcomingWidget()
                  : historyWidget(),
            ),
          ],
        ),
      ),
    );
  }
  Widget bookingTabBar() {
    return Container(
      height: 40.h,
      padding: EdgeInsets.all(4.r),
      decoration: BoxDecoration(
        color: Color(0xFFEAEAEA),
        borderRadius: BorderRadius.circular(100.r),
      ),
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () {
                setState(() {
                  selectedTab = 0;
                });
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: selectedTab == 0
                      ? AppColors.white
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(18.r),
                  boxShadow: selectedTab == 0
                      ? [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 2),
                    ),
                  ]
                      : [],
                ),
                child: Text(
                  "Upcoming",
                  style: selectedTab == 0
                      ? AppStyle.bold17(const Color(0xFF0D1B5E))
                      : AppStyle.medium16(AppColors.textColor),),
              ),
            ),
          ),
          Expanded(
            child: GestureDetector(
              onTap: () {
                setState(() {
                  selectedTab = 1;
                });
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: selectedTab == 1
                      ? AppColors.white
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(18.r),
                  boxShadow: selectedTab == 1
                      ? [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 2),
                    ),
                  ]
                      : [],
                ),
                child: Text(
                  "History",
                  style: selectedTab == 1
                      ? AppStyle.bold17(const Color(0xFF0D1B5E))
                      : AppStyle.medium16(AppColors.textColor), ),
              ),
            ),
          ),
        ],
      ),
    );
  }
  Widget upcomingWidget() {
    return Column(
      children: [
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(16.r),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(16.r),
          ),
          child: Column(
            children: [
              Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(100.r),
                    child: Image.asset(
                      AppImages.profile2,
                      width: 44.w,
                      height: 44.h,
                      fit: BoxFit.cover,
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Dr. Noah Thomson",
                          style: AppStyle.medium16(
                            AppColors.textColor,
                          ),
                        ),
                        SizedBox(height: 4.h),

                        Text(
                          "Dentist",
                          style: AppStyle.regular14(
                             AppColors.textGrey
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 18.h),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 12.w,
                  vertical: 8.h,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFF7F7F7),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Row(
                  children: [
                    Row(
                      children: [
                        SvgPicture.asset(
                          AppIcons.calendar,
                          width: 17.w,
                          height: 17.h,
                        ),
                        SizedBox(width: 8.w),
                        Text(
                          "Feb.15",
                          style: AppStyle.medium12(
                            AppColors.textColor,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(width: 20.w),
                    Row(
                      children: [
                        SvgPicture.asset(
                          AppIcons.clock,
                          width: 17.w,
                          height: 17.h,
                        ),
                        SizedBox(width: 8.w),
                        Text(
                          "15:30",
                          style: AppStyle.medium12(
                            AppColors.textColor,
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    GestureDetector(
                      onTap: () {},
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 12.w,
                          vertical: 8.h,
                        ),

                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(10.r),
                        ),

                        child: Row(
                          children: [
                            SvgPicture.asset(
                              AppIcons.file,
                              width: 17.w,
                              height: 17.h,
                            ),

                            SizedBox(width: 6.w),

                            Text(
                              "View details",
                              style: AppStyle.medium12(
                                const Color(0xFF0D1B5E),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        )
      ],
    );
  }
  Widget historyWidget() {
    return Column(
      children: [
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(16.r),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(16.r),
          ),
          child: Column(
            children: [
              Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(100.r),
                    child: Image.asset(
                      AppImages.profile2,
                      width: 44.w,
                      height: 44.h,
                      fit: BoxFit.cover,
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Dr. Noah Thomson",
                          style: AppStyle.medium16(
                            AppColors.textColor,
                          ),
                        ),
                        SizedBox(height: 4.h),

                        Text(
                          "Dentist",
                          style: AppStyle.regular14(
                              AppColors.textGrey
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    height: 24.h,
                    width: 64.w,
                    decoration: BoxDecoration(
                      color: Color(0xFFB8E0B0).withOpacity(0.3),
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    child: Center(child: Text("Complete",style: AppStyle.textStyle12Regular(AppColors.greenText),)),
                  ),
                ],
              ),
              SizedBox(height: 18.h),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 12.w,
                  vertical: 8.h,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFF7F7F7),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Row(
                  children: [
                    Row(
                      children: [
                        SvgPicture.asset(
                          AppIcons.calendar,
                          width: 17.w,
                          height: 17.h,
                        ),
                        SizedBox(width: 8.w),
                        Text(
                          "Feb.15",
                          style: AppStyle.medium12(
                            AppColors.textColor,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(width: 20.w),
                    Row(
                      children: [
                        SvgPicture.asset(
                          AppIcons.clock,
                          width: 17.w,
                          height: 17.h,
                        ),
                        SizedBox(width: 8.w),
                        Text(
                          "15:30",
                          style: AppStyle.medium12(
                            AppColors.textColor,
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    GestureDetector(
                      onTap: () {},
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 12.w,
                          vertical: 8.h,
                        ),

                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(10.r),
                        ),

                        child: Row(
                          children: [
                            SvgPicture.asset(
                              AppIcons.file,
                              width: 17.w,
                              height: 17.h,
                            ),

                            SizedBox(width: 6.w),

                            Text(
                              "View details",
                              style: AppStyle.medium12(
                                const Color(0xFF0D1B5E),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 6.h,),
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(16.r),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(16.r),
          ),
          child: Column(
            children: [
              Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(100.r),
                    child: Image.asset(
                      AppImages.profile2,
                      width: 44.w,
                      height: 44.h,
                      fit: BoxFit.cover,
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Dr. John Smith",
                          style: AppStyle.medium16(
                            AppColors.textColor,
                          ),
                        ),
                        SizedBox(height: 4.h),

                        Text(
                          "Cardiology",
                          style: AppStyle.regular14(
                              AppColors.textGrey
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    height: 24.h,
                    width: 64.w,
                    decoration: BoxDecoration(
                      color: AppColors.red.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    child: Center(child: Text("Canceled",style: AppStyle.textStyle12Regular(AppColors.red),)),
                  ),
                ],
              ),
              SizedBox(height: 18.h),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 12.w,
                  vertical: 8.h,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFF7F7F7),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Row(
                  children: [
                    Row(
                      children: [
                        SvgPicture.asset(
                          AppIcons.calendar,
                          width: 17.w,
                          height: 17.h,
                        ),
                        SizedBox(width: 8.w),
                        Text(
                          "Feb.13",
                          style: AppStyle.medium12(
                            AppColors.textColor,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(width: 20.w),
                    Row(
                      children: [
                        SvgPicture.asset(
                          AppIcons.clock,
                          width: 17.w,
                          height: 17.h,
                        ),
                        SizedBox(width: 8.w),
                        Text(
                          "1 hours",
                          style: AppStyle.medium12(
                            AppColors.textColor,
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    GestureDetector(
                      onTap: () {},
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 12.w,
                          vertical: 8.h,
                        ),

                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(10.r),
                        ),

                        child: Row(
                          children: [
                            SvgPicture.asset(
                              AppIcons.file,
                              width: 17.w,
                              height: 17.h,
                            ),

                            SizedBox(width: 6.w),

                            Text(
                              "View details",
                              style: AppStyle.medium12(
                                const Color(0xFF0D1B5E),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}