import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:sehat_client/src/app_theme/app_colors.dart';
import 'package:sehat_client/src/app_theme/app_style.dart';
import '../../../app_theme/app_icons.dart';

class ServicesScreen extends StatefulWidget {
  const ServicesScreen({super.key});

  @override
  State<ServicesScreen> createState() => _ServicesScreenState();
}

class _ServicesScreenState extends State<ServicesScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteBg,
      appBar: AppBar(
        surfaceTintColor: Colors.transparent,
        centerTitle: true,
        backgroundColor: AppColors.white,
        title: Text("Services",style: AppStyle.medium16(AppColors.textColor),),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 12.h,),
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
                  categoryWidget(
                    title: "Cardiology",
                    icon:Image.asset(
                      AppImages.services1,
                      fit: BoxFit.cover,
                    ),
                    onTap: () {},
                  ),
                  categoryWidget(
                    title: "Stamatology",
                    icon: Image.asset(
                      AppImages.services2,
                      fit: BoxFit.cover,
                    ),
                    onTap: () {
                      context.push("/services_detail");
                    },
                  ),
                  categoryWidget(
                    title: "Neurology",
                    icon: Image.asset(
                      AppImages.services3,
                      fit: BoxFit.cover,
                    ),
                    onTap: () {},
                  ),
                  categoryWidget(
                    title: "Ophthalmology",
                    icon: Image.asset(
                      AppImages.services4,
                      fit: BoxFit.cover,
                    ),
                    onTap: () {},
                  ),
                  categoryWidget(
                    title: "Laboratory",
                    icon: Image.asset(
                      AppImages.services5,
                      fit: BoxFit.cover,
                    ),
                    onTap: () {},
                  ),
                  categoryWidget(
                    title: "Dermatology",
                    icon: Image.asset(
                      AppImages.services6,
                      fit: BoxFit.cover,
                    ),
                    onTap: () {},
                  ),
                  categoryWidget(
                    title: "Otolaryngology",
                    icon: Image.asset(
                      AppImages.services7,
                      fit: BoxFit.cover,
                    ),
                    onTap: () {},
                  ),
                  categoryWidget(
                    title: "Orthopedics",
                    icon: Image.asset(
                      AppImages.services8,
                      fit: BoxFit.cover,
                    ),
                    onTap: () {},
                  ),
                  categoryWidget(
                    title: "Endocrinology",
                    icon: Image.asset(
                      AppImages.services9,
                      fit: BoxFit.cover,
                    ),
                    onTap: () {},
                  ),
                  categoryWidget(
                    title: "Pulmonology",
                    icon: Image.asset(
                      AppImages.services10,
                      fit: BoxFit.cover,
                    ),
                    onTap: () {},
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
  Widget categoryWidget({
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
