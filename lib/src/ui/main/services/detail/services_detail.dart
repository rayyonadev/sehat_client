import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:sehat_client/src/app_theme/app_colors.dart';
import 'package:sehat_client/src/app_theme/app_icons.dart';
import 'package:sehat_client/src/app_theme/app_style.dart';
import 'package:sehat_client/src/widget/button_widget.dart';

class ServicesDetail extends StatefulWidget {
  const ServicesDetail({super.key});

  @override
  State<ServicesDetail> createState() => _ServicesDetailState();
}

class _ServicesDetailState extends State<ServicesDetail> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteBg,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        surfaceTintColor: Colors.transparent,
        centerTitle: true,
        leading: IconButton(onPressed: (){
          Navigator.pop(context);
        }, icon: Icon(Icons.arrow_back_ios,size: 24,)),
        title: Text("Stamotology",style: AppStyle.medium16(AppColors.textColor),),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Container(
                    margin: EdgeInsets.symmetric(vertical: 10.h,horizontal: 16.w),
                    padding: EdgeInsets.only(bottom: 12.h),
                    width: 1.sw,
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(16.r),
                    ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 12.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 16.h,),
                          Text("Stamatology",style: AppStyle.medium16(AppColors.textColor),),
                          SizedBox(height: 16.h,),
                          Container(
                            padding: EdgeInsets.symmetric(vertical: 8.h,horizontal: 12.w),
                            width: 1.sw,
                            decoration: BoxDecoration(
                              color: AppColors.whiteBg,
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                            child: Column(
                              children: [
                                Text("The Stomatology Service delivers comprehensive, patient-centered dental care through a coordinated, multidisciplinary team approach. We offer advanced and integrated treatment options for a wide range of oral, dental, and maxillofacial conditions.",
                                  style: AppStyle.regular14(AppColors.textColor),),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 10.h,),
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: 16.w),
                    padding: EdgeInsets.only(top: 16.h,left: 12.w,right: 12.w,bottom: 12.h),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(16.r),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Meet our doctors",style: AppStyle.medium16(AppColors.textColor),),
                        SizedBox(height: 12.h,),
                        doctorsCardWidget(
                        image: Image.asset(AppImages.doctorImage1),
                        drName: "Dr. Elena Voss",
                        field: "Pediatrician",
                         onTap: () {
                           context.push("/dr_detail_screen");
                         }
                        ),
                        SizedBox(height: 10.h,),
                        doctorsCardWidget(
                        image: Image.asset(AppImages.doctorImage2),
                        drName: "Dr. Marcus Lyle",
                        field: "Orthopedic Surgeon", onTap: () {  }
                        ),
                        SizedBox(height: 10.h,),
                        doctorsCardWidget(
                            image: Image.asset(AppImages.doctorImage3),
                            drName: "Dr. Fiona Hargrove",
                            field: "Cardiologist", onTap: () {  }
                        ),
                        SizedBox(height: 10.h,),
                        doctorsCardWidget(
                            image: Image.asset(AppImages.doctorImage4),
                            drName: "Dr. Samuel Treadwell",
                            field: "Neurologist", onTap: () {  }
                        ),
                        SizedBox(height: 10.h,),
                        doctorsCardWidget(
                            image: Image.asset(AppImages.doctorImage5),
                            drName: "Dr. Clara Winslow",
                            field: "Dermatologist", onTap: () {  }
                        ),
                        SizedBox(height: 10.h,),
                      ],
                    ),
                  ),
                  SizedBox(height: 10.h,),
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: 16.w),
                    padding: EdgeInsets.symmetric(horizontal: 12.w,vertical: 16.h),
                    width: 1.sw,
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(16.r),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Diagnostics",style: AppStyle.medium16(AppColors.textColor),),
                        SizedBox(height: 12.h,),
                        Row(
                          children: [
                            Container(
                              width: 154.5.w,
                              height: 115.h,
                              padding: EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: AppColors.whiteBg,
                                borderRadius: BorderRadius.circular(16.r),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "X-ray",
                                    style:  AppStyle.medium16(AppColors.textColor),
                                  ),
                                  Spacer(),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      SizedBox(
                                        width: 48,
                                        height: 48,
                                        child: Image.asset(AppImages.xRay),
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
                           Spacer(),
                            Container(
                              width: 154.5.w,
                              height: 115.h,
                              padding: EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: AppColors.whiteBg,
                                borderRadius: BorderRadius.circular(16.r),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Mskt",
                                    style:  AppStyle.medium16(AppColors.textColor),
                                  ),
                                  Spacer(),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      SizedBox(
                                        width: 48,
                                        height: 48,
                                        child: Image.asset(AppImages.xRay),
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
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 10.h,),
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: 16.w),
                    padding: EdgeInsets.symmetric(horizontal: 12.w,vertical: 16.h),
                    width: 1.sw,
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(16.r),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                       children: [
                         Text("Why patients choose us?",style: AppStyle.medium16(AppColors.textColor),),
                         SizedBox(height: 12.h,),
                         Row(
                           children: [
                             Container(
                               padding: EdgeInsets.symmetric(horizontal: 6,vertical: 10),
                               width: 99.w,
                               decoration: BoxDecoration(
                                 color: AppColors.white,
                                 borderRadius: BorderRadius.circular(10.r),
                                 border: Border.all(color: AppColors.textColor.withOpacity(0.1)),
                               ),
                               child: Column(
                                 crossAxisAlignment: CrossAxisAlignment.center,
                                 children:[
                                   Container(
                                     height: 48.h,
                                     width: 48.w,
                                     decoration: BoxDecoration(
                                       color: AppColors.whiteContainer,
                                       borderRadius: BorderRadius.circular(100.r),
                                     ),
                                     child: Center(
                                       child: SvgPicture.asset(AppIcons.container1,fit: BoxFit.cover,),
                                     ),
                                   ),
                                   SizedBox(height: 10.h,),
                                   Text("Advanced technology",style: AppStyle.medium16(AppColors.textColor),),
                                   SizedBox(height: 4.h,),
                                   Text("Precision and",style: AppStyle.textStyle12Regular(AppColors.textGrey),),
                                   Text("safety",style: AppStyle.textStyle12Regular(AppColors.textGrey),),
            
                                 ],
                               ),
                             ),
                             Spacer(),
                             Container(
                               padding: EdgeInsets.symmetric(horizontal: 6,vertical: 10),
                               width: 99.w,
                               decoration: BoxDecoration(
                                 color: AppColors.white,
                                 borderRadius: BorderRadius.circular(10.r),
                                 border: Border.all(color: AppColors.textColor.withOpacity(0.1)),
                               ),
                               child: Column(
                                 crossAxisAlignment: CrossAxisAlignment.center,
                                 children:[
                                   Container(
                                     height: 48.h,
                                     width: 48.w,
                                     decoration: BoxDecoration(
                                       color: AppColors.whiteContainer,
                                       borderRadius: BorderRadius.circular(100.r),
                                     ),
                                     child: Center(
                                       child: SvgPicture.asset(AppIcons.container2,fit: BoxFit.cover,),
                                     ),
                                   ),
                                   SizedBox(height: 10.h,),
                                   Text("Personalized care",style: AppStyle.medium16(AppColors.textColor),),
                                   SizedBox(height: 4.h,),
                                   Text("Plans for your",style: AppStyle.textStyle12Regular(AppColors.textGrey),),
                                   Text("condition",style: AppStyle.textStyle12Regular(AppColors.textGrey),),
            
                                 ],
                               ),
                             ),
                             Spacer(),
                             Container(
                               padding: EdgeInsets.symmetric(horizontal: 6,vertical: 10),
                               width: 99.w,
                               decoration: BoxDecoration(
                                 color: AppColors.white,
                                 borderRadius: BorderRadius.circular(10.r),
                                 border: Border.all(color: AppColors.textColor.withOpacity(0.1)),
                               ),
                               child: Column(
                                 crossAxisAlignment: CrossAxisAlignment.center,
                                 children:[
                                   Container(
                                     height: 48.h,
                                     width: 48.w,
                                     decoration: BoxDecoration(
                                       color: AppColors.whiteContainer,
                                       borderRadius: BorderRadius.circular(100.r),
                                     ),
                                     child: Center(
                                       child: SvgPicture.asset(AppIcons.container3,fit: BoxFit.cover,),
                                     ),
                                   ),
                                   SizedBox(height: 10.h,),
                                   Text("Minimal discomfort",style: AppStyle.medium16(AppColors.textColor),),
                                   SizedBox(height: 4.h,),
                                   Text("Comfort-first",style: AppStyle.textStyle12Regular(AppColors.textGrey),),
                                   Text("methods",style: AppStyle.textStyle12Regular(AppColors.textGrey),),
            
                                 ],
                               ),
                             ),
                           ],
                         ),
                       ],
                    ),
                  ),
                  SizedBox(height: 10.h,),
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: 16.w),
                    padding: EdgeInsets.symmetric(horizontal: 12.w,vertical: 16.h),
                    width: 1.sw,
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(16.r),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Treatment gallery",style: AppStyle.medium16(AppColors.textColor),),
                        SizedBox(height: 12.h,),
                        Row(
                          children: [
                            Container(
                              height: 155.h,
                              width: 155.w,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(16.r),
                              ),
                              child: Image.asset(AppImages.servicesImg1,fit: BoxFit.cover,),
                            ),
                            Spacer(),
                            Container(
                              height: 155.h,
                              width: 155.w,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(16.r),
                              ),
                              child: Image.asset(AppImages.servicesImg2,fit: BoxFit.cover,),
                            ),
                          ],
                        ),
                        SizedBox(height: 10.h,),
                        Container(
                          height: 319.h,
                          width: 1.sw,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16.r),
                          ),
                          child: Image.asset(AppImages.servicesImg3,fit: BoxFit.cover,),
                        ),
                        SizedBox(height: 10.h,),
                        Row(
                          children: [
                            Container(
                              height: 155.h,
                              width: 155.w,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(16.r),
                              ),
                              child: Image.asset(AppImages.servicesImg4,fit: BoxFit.cover,),
                            ),
                            Spacer(),
                            Container(
                              height: 155.h,
                              width: 155.w,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(16.r),
                              ),
                              child: Image.asset(AppImages.servicesImg5,fit: BoxFit.cover,),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 10.h,),
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: 16.w),
                    padding: EdgeInsets.all(12),
                    width: 1.sw,
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(16.r),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 7.h,),
                        Text("Location",style: AppStyle.medium16(AppColors.textColor),),
                        SizedBox(height: 12.h,),
                        Container(
                          height: 167.h,
                          decoration:BoxDecoration(
                            borderRadius: BorderRadius.circular(10.r),
                          ),
                          child:Image.asset(AppImages.servicesImg6,fit: BoxFit.cover,) ,
                        ),
                        SizedBox(height: 10.h,),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 8.w,vertical: 10.h),
                          height: 40.h,
                          width: 1.sw,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8.r),
                            color: AppColors.whiteBg,
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SvgPicture.asset(AppIcons.hospital),
                              SizedBox(width: 8.w,),
                              Text("Name of the hospital",style: AppStyle.regular16(AppColors.textGrey),),
                              Spacer(),
                              Text("Sehat clinic",style: AppStyle.medium16(AppColors.textColor),),
                            ],
                          ),
                        ),
                        SizedBox(height: 10.h,),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 8.w,vertical: 8.h),
                         // height: 64.h,
                          width: 1.sw,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8.r),
                            color: AppColors.whiteBg,
                          ),
                          child: Column(
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SvgPicture.asset(AppIcons.location),
                                  SizedBox(width: 8.w,),
                                  Text("Location",style: AppStyle.regular16(AppColors.textGrey),),
                                ],
                              ),
                              SizedBox(height: 8.h,),
                              Text("Amir Temur Square, Toshkent, Uzbekistan",style: AppStyle.medium16(AppColors.textColor),),
                            ],
                          ),
                        ),
                        SizedBox(height: 10.h,),
                        Container(
                          height: 161.h,
                          width: 1.sw,
                          decoration: BoxDecoration(
                            color: AppColors.whiteBg,
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Spacer(),
                              Text("Mirzo Ulugbek Durmon Street 20-A",style: AppStyle.textStyle12Regular(AppColors.textColor),),
                              SizedBox(height: 8.h,),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 12.h,),
          ButtonWidget(
              text: "Schedule checkup",
              onTap: (){},
              btnColor: AppColors.btnColor,
              textColor: AppColors.white
          ),
          SizedBox(height: 12.h,),
        ],
      ),
    );
  }
  Widget doctorsCardWidget({
    required Widget image,
    required String drName,
    required String field,
    required Function() onTap,
}){
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 84.h,
        decoration: BoxDecoration(
          color: AppColors.whiteBg,
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              margin: EdgeInsets.all(10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10.r),
              ),
              child:image,
            ),
            Padding(
              padding: EdgeInsets.only(top: 15.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(drName,style: AppStyle.medium16(AppColors.textColor),),
                  SizedBox(height: 10.h,),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12.w,vertical: 4.h),
                    decoration: BoxDecoration(
                      color: Color(0xff001E62).withOpacity(0.15),
                      borderRadius: BorderRadius.circular(6.r),
                    ),
                    child: Text(field,style: AppStyle.textStyle12Regular(AppColors.primary),),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}