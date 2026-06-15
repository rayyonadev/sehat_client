import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:sehat_client/src/app_theme/app_colors.dart';
import 'package:sehat_client/src/app_theme/app_style.dart';
import 'package:sehat_client/src/widget/button_widget.dart';

class AccountScreen extends StatefulWidget {
  const AccountScreen({super.key});

  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Column(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 63.h,),
                IconButton(onPressed: (){
                  context.pop();
                }, icon: Icon(Icons.arrow_back,size: 24,),),
                SizedBox(height: 32.h,),
                Padding(
                  padding: EdgeInsets.only(left: 20.w),
                  child: Text("Complete your profile",style: AppStyle.semiBold20(AppColors.textColor),),
                ),
                SizedBox(height: 12.h,),
                Padding(
                  padding: EdgeInsets.only(left: 20.w),
                  child: Text("This information helps us personalize your ",style: AppStyle.regular16(AppColors.textGrey),),
                ),
                Padding(
                  padding: EdgeInsets.only(left: 20.w),
                  child: Text("experience and ensure better care ",style: AppStyle.regular16(AppColors.textGrey),),
                ),
                SizedBox(height: 24.h,),
                Padding(
                  padding: EdgeInsets.only(left: 20.w),
                  child:Row(
                    children: [
                      Text("Full Name",style: AppStyle.medium16(AppColors.textColor),),
                      Text(" *",style: AppStyle.regular16(AppColors.pink),),
                    ],
                  ),
                ),
                SizedBox(height: 8.h,),
                textFieldWidget(),
                SizedBox(height: 16.h,),
                Padding(
                  padding: EdgeInsets.only(left: 20.w),
                  child:Row(
                    children: [
                      Text("Gender",style: AppStyle.medium16(AppColors.textColor),),
                      Text(" *",style: AppStyle.regular16(AppColors.pink),),
                    ],
                  ),
                ),
                SizedBox(height: 8.h,),
                textFieldWidget(),
                SizedBox(height: 16.h,),
                Padding(
                  padding: EdgeInsets.only(left: 20.w),
                  child:Text("Date of Birth",style: AppStyle.medium16(AppColors.textColor),),
                ),
                SizedBox(height: 8.h,),
                textFieldWidget(),
              ],
            ),
          ),
          ButtonWidget(text: "Continue", onTap: (){
            context.go("/main");
          }, btnColor: AppColors.btnColor, textColor: AppColors.white),
          SizedBox(height: 50.h,),

        ],
      ),
    );
  }
  Widget textFieldWidget(){
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20.w),
      height: 44.h,
      width: 1.sw,
      child: TextField(
        style: AppStyle.textStyle14Medium(AppColors.textColor),
        decoration: InputDecoration(
          contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
          filled: true,
          fillColor: Colors.white,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(100.r),
            borderSide: BorderSide(color: Color(0xffE2E8F0)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(100.r),
            borderSide: BorderSide(color: AppColors.primary, width: 1.5),
          ),
        ),
      ),
    );
  }
}