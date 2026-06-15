import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sehat_client/src/app_theme/app_colors.dart';
import 'package:sehat_client/src/app_theme/app_icons.dart';
import '../../../../../app_theme/app_style.dart';

class DrDetailScreen extends StatefulWidget {
  const DrDetailScreen({super.key});

  @override
  State<DrDetailScreen> createState() => _DrDetailScreenState();
}

class _DrDetailScreenState extends State<DrDetailScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteBg,
      appBar:AppBar(
        backgroundColor: AppColors.white,
        surfaceTintColor: Colors.transparent,
        centerTitle: true,
        leading: IconButton(onPressed: (){
          Navigator.pop(context);
        }, icon: Icon(Icons.arrow_back_ios,size: 24,)),
        title: Text("Dr. Karim Nasrov",style: AppStyle.medium16(AppColors.textColor),),
      ),
      body: Column(
        children: [
          Container(
            margin: EdgeInsets.symmetric(horizontal: 16.w,vertical: 10.h),
            padding: EdgeInsets.symmetric(horizontal: 16.w,vertical: 10.h),
            height: 96.h,
            width: 1.sw,
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(16.r),
            ),
            child: Row(
              children: [
                Container(
                  height: 76.h,
                  width: 76.w,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  child: Image.asset(AppImages.doctorImage2,fit: BoxFit.cover,),
                ),
                SizedBox(width: 8.w,),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
      );
  }
}
