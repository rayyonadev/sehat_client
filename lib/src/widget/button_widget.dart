import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sehat_client/src/app_theme/app_colors.dart';
import 'package:sehat_client/src/app_theme/app_style.dart';

class ButtonWidget extends StatelessWidget {
  final String text;
  final Function() onTap;
  final Color btnColor;
  final Color textColor;
  const ButtonWidget({super.key, required this.text, required this.onTap, required this.btnColor, required this.textColor});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 20.w),
        height: 48.h,
        width: 1.sw,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: btnColor,
          borderRadius: BorderRadius.circular(100.r),
        ),
        child: Center(
          child: Text(text, style: AppStyle.regular18(AppColors.white)),
        ),
      ),
    );
  }
}