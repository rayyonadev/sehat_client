import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppStyle {
  static TextStyle _baseStyle(double size, FontWeight weight, Color color) {
    return TextStyle(
      fontFamily: 'Montreal',
      fontSize: size.sp,
      fontWeight: weight,
      color: color,
    );
  }

  static TextStyle medium36(Color color) =>
      _baseStyle(36, FontWeight.w500, color);

  static TextStyle regular18(Color color) =>
      _baseStyle(18, FontWeight.w400, color);

  static TextStyle bold17(Color color) =>
      _baseStyle(17, FontWeight.w700, color);

  static TextStyle semiBold20(Color color) =>
      _baseStyle(20, FontWeight.w500, color);

  static TextStyle semiBold14(Color color) =>
      _baseStyle(14, FontWeight.w500, color);

  static TextStyle regular16(Color color) =>
      _baseStyle(16, FontWeight.w400, color);

  static TextStyle textStyle14Medium(Color color) =>
      _baseStyle(14, FontWeight.w600, color);

  static TextStyle medium16(Color color) =>
      _baseStyle(16, FontWeight.w600, color);

  static TextStyle medium12(Color color) =>
      _baseStyle(12, FontWeight.w600, color);

  static TextStyle textStyle14Small(Color color) =>
      _baseStyle(14, FontWeight.w500, color);

  static TextStyle regular14(Color color) =>
      _baseStyle(14, FontWeight.w500, color);

  static TextStyle textStyle12Regular(Color color) =>
      _baseStyle(12, FontWeight.w500, color);
}