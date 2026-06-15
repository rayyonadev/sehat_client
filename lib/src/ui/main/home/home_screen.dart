import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:sehat_client/src/app_theme/app_colors.dart';
import 'package:sehat_client/src/app_theme/app_icons.dart';
import 'package:sehat_client/src/app_theme/app_style.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<String> stories = [
    AppImages.story1,
    AppImages.story2,
    AppImages.story3,
    AppImages.story4,
    AppImages.story5,
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteBg,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Builder(
            builder: (context) {
              return Row(
                children: [
                  GestureDetector(
                    onTap: (){
                      Scaffold.of(context).openDrawer();
                    },
                    child: Container(
                      width: 40.r,
                      height: 40.r,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(50),
                      ),
                      child: ClipRRect(
                          borderRadius: BorderRadius.circular(50),
                          child: Image.asset(AppImages.profile1,fit: BoxFit.cover,)),
                    ),
                  ),
                  Spacer(),
                  Container(
                    padding: EdgeInsets.all(5.r),
                    width: 95.w,
                    height: 36.h,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(50),
                        color: AppColors.white.withOpacity(0.1)
                    ),
                    child: Row(
                      children: [
                        SizedBox(width: 4.w,),
                        SvgPicture.asset(AppIcons.frame,fit: BoxFit.cover,),
                        SizedBox(width: 4.w,),
                        Text("20.000",style: AppStyle.textStyle14Medium(AppColors.white),)
                      ],
                    ),
                  ),
                  Spacer(),
                  Container(
                    padding: EdgeInsets.all(10.r),
                    width: 40.r,
                    height: 40.r,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(50),
                        color: AppColors.white.withOpacity(0.1)
                    ),
                    child: SvgPicture.asset(AppIcons.notification),
                  ),
                ],
              );
            }
        ),
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(32.r))
        ),
        backgroundColor: AppColors.primary,
        bottom: PreferredSize(preferredSize: Size.fromHeight(64.h), child: Container(
          margin: EdgeInsets.only(bottom: 12.h,left: 16.w,right: 16.w),
          width: 1.sw,
          height: 44,
          decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(24)
          ),
          child: TextField(
            style: AppStyle.regular16(AppColors.textColor),
            decoration: InputDecoration(
                hintText: "Search for service or doctors...",
                border: InputBorder.none,
                prefixIcon: Padding(
                  padding: EdgeInsets.all(8.r),
                  child: SvgPicture.asset(AppIcons.search),
                )
            ),
          ),
        )),
      ),
      body: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        child: Column(
          children: [
            SizedBox(height: 20.h,),
            SizedBox(
              height: 70.h,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: stories.length,
                itemBuilder: (context, index) {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Padding(
                        padding:  EdgeInsets.only(left: 10.w),
                        child: Container(
                          width: 64.w,
                          height: 64.w,
                          child:Image.asset(stories[index],fit: BoxFit.cover,),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
            SizedBox(height: 14.h,),
            Container(
              margin: EdgeInsets.symmetric(horizontal: 16.w),
              height: 154.h,
              width: 1.sw,
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(16.r),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.only(top: 12.h,left: 12.w),
                    child: Text("Scheduled doctor's appointment",style: AppStyle.medium16(AppColors.red),),
                  ),
                  SizedBox(height: 14.h,),
                  Row(
                    children: [
                      Container(
                        margin: EdgeInsets.only(left: 14.w),
                        height: 44.h,
                       width: 44.w,
                       child: Image.asset(AppImages.profile2,fit: BoxFit.cover,)),
                      SizedBox(width: 8.w,),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Dr. Noah Thomson",style: AppStyle.medium16(AppColors.primary),),
                          SizedBox(width: 8.w,),
                          Container(
                            height: 24.h,
                            width: 65.w,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(6.r),
                              color:AppColors.greyCont,
                            ),
                            child: Center(
                              child: Text("Dentist",style: AppStyle.regular14(AppColors.primary),),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 10.h,),
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: 4.w),
                    height: 44.h,
                    width: 1.sw,
                  decoration: BoxDecoration(
                    color: AppColors.whiteBg,
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                    child: Padding(
                      padding: EdgeInsets.only(left: 8.w,right: 6.w),
                      child: Row(
                        children: [
                          SvgPicture.asset(AppIcons.calendar,height: 16,width: 16,),
                          SizedBox(width: 4.w,),
                          Text("Feb.15",style: AppStyle.medium12(AppColors.textColor),),
                          SizedBox(width: 18.w,),
                          SvgPicture.asset(AppIcons.clock,height: 16,width: 16,),
                          SizedBox(width: 4.w,),
                          Text("15:30",style: AppStyle.medium12(AppColors.textColor),),
                          Spacer(),
                          SvgPicture.asset(AppIcons.file,height: 16,width: 16,),
                          SizedBox(width: 4.w,),
                          Text("View details",style: AppStyle.medium12(AppColors.textColor),),
                          SizedBox(width: 14.w,),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 12.h,),
            Divider(
              color: AppColors.inputColor,
            ),
            SizedBox(height: 16.h,),
            Padding(
              padding:  EdgeInsets.symmetric(horizontal: 16.w),
              child: Row(
                children: [
                  Text("Events",style: AppStyle.semiBold14(AppColors.textColor),),
                  Spacer(),
                  Text("All",style: AppStyle.regular14(AppColors.textColor),),
                ],
              ),
            ),
            SizedBox(height: 16.h,),
            SizedBox(
              height: 320,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: 5,
                separatorBuilder: (_, __) => const SizedBox(width: 16),
                itemBuilder: (context, index) {
                  return Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8.w),
                    child: productWidget(),
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
  Widget productWidget(){
    return Container(
      width: 200.w,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(16.r),
              topRight: Radius.circular(16.r),
            ),
            child:Image.asset(AppImages.imageProduct,fit: BoxFit.cover,),
          ),

          Padding(
            padding: EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                   SvgPicture.asset(AppIcons.calendar,height: 17.h,width: 17.w,),
                    SizedBox(width: 6.w),
                    Text(
                      "Feb 15, 2024",
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.textColor,
                      ),
                    ),
                  ],
                ),
                 SizedBox(height: 14.h),
                 Text(
                  "Heart health matters",
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppStyle.medium16(AppColors.textColor),
                ),
                SizedBox(height: 10.h),
                Text(
                  "Understanding cardiovascular care prevention strategies",
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: AppStyle.regular14(AppColors.textGrey),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
