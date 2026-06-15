import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:pinput/pinput.dart';
import 'package:sehat_client/src/app_theme/app_colors.dart';
import 'package:sehat_client/src/widget/button_widget.dart';
import '../../../../app_theme/app_style.dart';

class VerificationScreen extends StatefulWidget {
  const VerificationScreen({super.key});

  @override
  State<VerificationScreen> createState() => _VerificationScreenState();
}

class _VerificationScreenState extends State<VerificationScreen> {
  final TextEditingController _controller = TextEditingController();
  bool isLoading = false;
  bool isCompleted = false;
  final int length = 6;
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
                  child: Text("Verify your number",style: AppStyle.semiBold20(AppColors.textColor),),
                ),
                SizedBox(height: 12.h,),
                Padding(
                  padding: EdgeInsets.only(left: 20.w),
                  child: Text("Enter the 6 digit code sent to ",style: AppStyle.regular16(AppColors.textGrey),),
                ),
                Padding(
                  padding: EdgeInsets.only(left: 20.w),
                  child: Text("+998 90 123 45 67. Please enter it ",style: AppStyle.regular16(AppColors.textGrey),),
                ),
                SizedBox(height: 24.h,),
                Padding(
                padding: EdgeInsets.only(left: 20.w),
                child: pinPutWidget()),
                SizedBox(height: 16.h,),
                Padding(
                  padding: EdgeInsets.only(left: 20.w),
                  child: Row(
                    children: [
                      Text("Didn’t get the code?",style: AppStyle.regular14(AppColors.textColor),),
                    Text("Resend code",style: AppStyle.regular14(AppColors.primary),),
                    ],
                  ),
                ),
              ],
            ),
          ),
          ButtonWidget(
            text: "Continue",
            btnColor: isCompleted
                ? AppColors.btnColor
                : AppColors.btnBgColor,
            textColor: AppColors.textColor,
            onTap: () async {
              if (!isCompleted || isLoading) return;

              setState(() {
                isLoading = true;
              });
              await Future.delayed(Duration(seconds: 3));
              setState(() {
                isLoading = false;
              });
              context.push('/account');
            },
          ),    SizedBox(height: 50.h,),
        ],
      ),
    );
  }
  Widget pinPutWidget(){
    return Pinput(
      controller: _controller,
      length: 6,
      separatorBuilder: (index) => SizedBox(width: 12.w),
      keyboardType: TextInputType.number,
      mainAxisAlignment: MainAxisAlignment.center,

      onChanged: (value) {
        setState(() {
          isCompleted = value.length == 6;
        });
      },

      defaultPinTheme: PinTheme(
        width: 44.w,
        height: 44.h,
        textStyle: TextStyle(
          fontSize: 30,
          fontWeight: FontWeight.w600,
        ),
        decoration: BoxDecoration(
          color: AppColors.white,
          border: Border.all(color: AppColors.inputColor),
          borderRadius: BorderRadius.circular(100.r),
        ),
      ),
      focusedPinTheme: PinTheme(
        width: 44.w,
        height: 44.h,
        decoration: BoxDecoration(
          border: Border.all(color:AppColors.blue, width: 1),
          borderRadius: BorderRadius.circular(100.r),
        ),
      ),
      submittedPinTheme: PinTheme(
        width: 44,
        height: 44,
        textStyle: AppStyle.regular16(AppColors.textColor),
        decoration: BoxDecoration(
          color: AppColors.white,
          border: Border.all(color: AppColors.inputColor),
          borderRadius: BorderRadius.circular(100.r),
        ),
      ),
      );
  }}
