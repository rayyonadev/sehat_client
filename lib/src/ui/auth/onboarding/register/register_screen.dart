import 'package:flutter/material.dart';
import 'package:flutter_multi_formatter/formatters/phone_input_formatter.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:sehat_client/src/app_theme/app_colors.dart';
import 'package:sehat_client/src/app_theme/app_style.dart';
import 'package:sehat_client/src/widget/button_widget.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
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
                  child: Text("Let’s start with your phone number",style: AppStyle.semiBold20(AppColors.textColor),),
                ),
                SizedBox(height: 12.h,),
                Padding(
                  padding: EdgeInsets.only(left: 20.w),
                  child: Text("We will text you a code to verify your identity.",style: AppStyle.regular16(AppColors.textGrey),),
                ),
                SizedBox(height: 24.h,),
                Row(
                  children: [
                    SizedBox(width: 20.w,),
                    Text("Phone number",style: AppStyle.regular14(AppColors.textColor),),
                    Text("*",style: AppStyle.regular14(AppColors.pink),),
                  ],
                ),
                SizedBox(height: 8.h,),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: SizedBox(
                    width: double.infinity, // 1/1 (full width)
                    child: TextField(
                      keyboardType: TextInputType.phone,
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.black,
                        fontWeight: FontWeight.w500,
                      ),
                      inputFormatters: [
                        PhoneInputFormatter(
                          defaultCountryCode: 'UZ',
                          allowEndlessPhone: false,
                        ),
                      ],
                      decoration: InputDecoration(
                        hintText: "+998 90 123 45 67",
                        hintStyle: AppStyle.regular14(AppColors.textColor),
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 14,
                        ),

                        filled: true,
                        fillColor: AppColors.white,

                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30), // dumaloq
                          borderSide: BorderSide.none,
                        ),

                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                          borderSide: BorderSide(color: Colors.grey.shade300),
                        ),

                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                          borderSide: BorderSide(color: Colors.blue),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Row(
            children: [
              SizedBox(width: 28.w,),
              Text("Already have an account?",style: AppStyle.regular16(AppColors.textColor),),
              Text("Log in",style: AppStyle.regular16(AppColors.blue),),
            ],
          ),
          SizedBox(height: 24.h,),
          ButtonWidget(text: "Continue", onTap: (){}, btnColor: AppColors.btnColor, textColor: AppColors.white),
          SizedBox(height: 50.h,),
        ],
      ),
    );
  }
}
