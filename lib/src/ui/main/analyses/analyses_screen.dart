import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:sehat_client/src/app_theme/app_colors.dart';
import 'package:sehat_client/src/app_theme/app_style.dart';
import '../../../app_theme/app_icons.dart';

class AnalysesScreen extends StatefulWidget {
  const AnalysesScreen({super.key});

  @override
  State<AnalysesScreen> createState() => _AnalysesScreenState();
}

class _AnalysesScreenState extends State<AnalysesScreen> {
  int selectedTab = 0;
  final categories = [
    "Cardiology",
    "Laboratory",
    "Heart rate",
    "Blood pressure",
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteBg,
      appBar: AppBar(
        surfaceTintColor: Colors.transparent,
        backgroundColor: AppColors.white,
        centerTitle: true,
        title: Text("Analyses",style: AppStyle.medium16(AppColors.textColor),),
      ),
      body: Column(
        children: [
          SizedBox(height: 10.h,),
          analysesTabBar(),
          SizedBox(height: 10.h),
          Expanded(
            child: selectedTab == 0
                ? analysesWidget()
                : availableWidget(),
          ),
        ],
      ),
    );
  }
  Widget categoryItem(String title) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 10.w,
        vertical: 10.h,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Text(
        title,
        style: AppStyle.regular14(AppColors.textColor)
      ),
    );
  }
  Widget analysesTabBar() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 10.w),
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
                  "Analyses history",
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
                  "Available history",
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
  Widget analysesWidget() {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              height: 44.h,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16.r),
              ),
              child: TextField(
                style: AppStyle.regular16(AppColors.textColor),
                decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText: "Search your file....",
                  hintStyle: TextStyle(
                    color: const Color(0xFF64748B),
                    fontSize: 16.sp,
                  ),
                  prefixIcon: Padding(
                    padding: EdgeInsets.all(10.r),
                    child: SvgPicture.asset(
                      AppIcons.search,
                      width: 24.w,
                      height: 24.h,
                    ),
                  ),
                  contentPadding: EdgeInsets.symmetric(
                    vertical: 12.h,
                  ),
                ),
              ),
            ),
            SizedBox(height: 10.h,),
            SizedBox(
              height: 40.h,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                separatorBuilder: (_, __) => SizedBox(width: 8.w),
                itemBuilder: (_, index) {
                  return categoryItem(categories[index]);
                },
              ),
            ),
            SizedBox(height: 16.h,),
            Text("The last analyzes",style: AppStyle.medium16(AppColors.textColor),),
            SizedBox(height: 12.h,),
            analysisCard(
              title: "Cardiology",
              doctorName: "Dr. Emily Carter",
              date: "Feb 14, 2026",
              imagePath: AppImages.services1,
            ),
            SizedBox(height: 6.h,),
            analysisCard(
              title: "Stamatology",
              doctorName: "Dr. Lucas Bennett",
              date: "Feb 14, 2026",
              imagePath: AppImages.services2,
            ),
            SizedBox(height: 24.h,),
            Text("2024 year analyzes",style: AppStyle.medium16(AppColors.textColor),),
            SizedBox(height: 12.h,),
            analysisCard(
              title: "Neurology",
              doctorName: "Dr. Ava Mitchell",
              date: "Feb 14, 2026",
              imagePath: AppImages.services3,
            ),
            SizedBox(height: 6.h,),
            analysisCard(
              title: "Ophthalmology",
              doctorName: "Dr. Ethan Parker",
              date: "Feb 14, 2026",
              imagePath: AppImages.services4,
            ),
          ],
        ),
      ),
    );
  }
  Widget analysisCard({
    required String title,
    required String doctorName,
    required String date,
    required String imagePath,
  }) {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Row(
        children: [
          Image.asset(
            imagePath,
            width: 48.w,
            height: 48.h,
            fit: BoxFit.contain,
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF111827),
                    height: 1.2,
                  ),
                ),

                SizedBox(height: 4.h),

                Text(
                  doctorName,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                    color: const Color(0xFF374151),
                  ),
                ),

                SizedBox(height: 4.h),

                Text(
                  date,
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400,
                    color: const Color(0xFF64748B),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 12.w),
          Container(
            width: 40.w,
            height: 40.h,
            decoration: BoxDecoration(
              color: const Color(0xFFF1F5F9),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Center(
              child: SvgPicture.asset(
                AppIcons.download,
                width: 20.w,
                height: 20.h,
              ),
            ),
          ),
        ],
      ),
    );
  }
  Widget availableWidget() {
    return SingleChildScrollView(
      child: Column(
        children: [
          Container(
            margin: EdgeInsets.symmetric(horizontal: 16.w),
            width: double.infinity,
            height: 44.h,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16.r),
            ),
            child: TextField(
              style: AppStyle.regular16(AppColors.textColor),
              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: "Search",
                hintStyle: TextStyle(
                  color: const Color(0xFF64748B),
                  fontSize: 16.sp,
                ),
                prefixIcon: Padding(
                  padding: EdgeInsets.all(10.r),
                  child: SvgPicture.asset(
                    AppIcons.search,
                    width: 24.w,
                    height: 24.h,
                  ),
                ),
                contentPadding: EdgeInsets.symmetric(
                  vertical: 12.h,
                ),
              ),
            ),
          ),
          SizedBox(height: 8.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: GridView.count(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 16,
              childAspectRatio: 166.5 / 115,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                availableCardWidget(
                  title: "Cardiology",
                  icon:Image.asset(
                    AppImages.services1,
                    fit: BoxFit.cover,
                  ),
                  onTap: () {},
                ),
                availableCardWidget(
                  title: "Stamatology",
                  icon: Image.asset(
                    AppImages.services2,
                    fit: BoxFit.cover,
                  ),
                  onTap: () {},
                ),
                availableCardWidget(
                  title: "Neurology",
                  icon: Image.asset(
                    AppImages.services3,
                    fit: BoxFit.cover,
                  ),
                  onTap: () {},
                ),
                availableCardWidget(
                  title: "Ophthalmology",
                  icon: Image.asset(
                    AppImages.services4,
                    fit: BoxFit.cover,
                  ),
                  onTap: () {},
                ),
                availableCardWidget(
                  title: "Laboratory",
                  icon: Image.asset(
                    AppImages.services5,
                    fit: BoxFit.cover,
                  ),
                  onTap: () {},
                ),
                availableCardWidget(
                  title: "Dermatology",
                  icon: Image.asset(
                    AppImages.services6,
                    fit: BoxFit.cover,
                  ),
                  onTap: () {},
                ),
                availableCardWidget(
                  title: "Otolaryngology",
                  icon: Image.asset(
                    AppImages.services7,
                    fit: BoxFit.cover,
                  ),
                  onTap: () {},
                ),
                availableCardWidget(
                  title: "Orthopedics",
                  icon: Image.asset(
                    AppImages.services8,
                    fit: BoxFit.cover,
                  ),
                  onTap: () {},
                ),
                availableCardWidget(
                  title: "Endocrinology",
                  icon: Image.asset(
                    AppImages.services9,
                    fit: BoxFit.cover,
                  ),
                  onTap: () {},
                ),
                availableCardWidget(
                  title: "Pulmonology",
                  icon: Image.asset(
                    AppImages.services10,
                    fit: BoxFit.cover,
                  ),
                  onTap: () {},
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
  Widget availableCardWidget({
    required String title,
    required Widget icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 166.5.w,
        height: 115.h,
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style:  AppStyle.medium16(AppColors.textColor),
            ),
            Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  width: 48,
                  height: 48,
                  child: icon,
                ),

                const Icon(
                  Icons.arrow_forward,
                  size: 28,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
