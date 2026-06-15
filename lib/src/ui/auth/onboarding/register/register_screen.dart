import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'package:sehat_client/src/app_theme/app_colors.dart';
import 'package:sehat_client/src/app_theme/app_style.dart';
import 'package:sehat_client/src/widget/button_widget.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController _phoneController = TextEditingController();
  bool isCompleted = false;
  var maskFormatter = MaskTextInputFormatter(
    mask: '+998 ## ### ## ##',
    filter: { "#": RegExp(r'[0-9]') },
    type: MaskAutoCompletionType.lazy,
  );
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
                  child: TextField(
                    controller: _phoneController,
                    inputFormatters: [maskFormatter],
                    keyboardType: TextInputType.phone,
                    onChanged: (val) {
                      setState(() {
                        isCompleted = maskFormatter.getUnmaskedText().length == 9;
                      });
                    },
                    style: AppStyle.textStyle14Medium(AppColors.textColor),
                    decoration: InputDecoration(
                      hintText: "+998 _ _  _ _ _  _ _  _ _",
                      hintStyle: AppStyle.regular16(AppColors.textGrey.withOpacity(0.5)),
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
          ButtonWidget(
            text: "Continue",
            btnColor: isCompleted
                ? AppColors.btnColor
                : AppColors.btnBgColor,
            textColor: AppColors.textColor,
            onTap: () {
              if (!isCompleted) return;
              context.push("/verification");
            },
          ),
          SizedBox(height: 50.h,),
        ],
      ),
    );
  }
}
