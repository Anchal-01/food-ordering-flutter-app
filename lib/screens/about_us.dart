// import 'package:abmu_app/screens/verification_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../utils/colors.dart';
// import '../widgets/custom_textfield.dart';
// import '../widgets/custom_button.dart';
import 'package:abmu_app/utils/text_styles.dart';

class AboutUs extends StatelessWidget {
  const AboutUs({super.key});

  @override
  Widget build(BuildContext context) {
    // final size = MediaQuery.of(context).size;
    
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        child: Column(
          children: [
            SafeArea(
              bottom: false,
              child: Padding(
                padding: EdgeInsets.only(
                  left: 24.w,
                  top: 26.h,
                ),
                child: Row(
                  children: [
                    Builder(
                      builder: (context) {
                        return GestureDetector(
                          onTap: () {
                             Navigator.pop(context);
                          },
                          child: Container(
                            width: 50.w,
                            height: 50.h,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.all(Radius.circular(15)),
                            ),
                            child: Center(
                              child: Image.asset(
                                'assets/icons/back_tick.png',
                                width: 8.w,
                                height: 16.h,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                    SizedBox(width: 20.w),
                    Text("About Us", style: AppTextStyles.heading,)
                  ],
                ),
              ),
            ),
            SizedBox(height: 26.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: SizedBox(
                width: 366.w,
                height: 140.h,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(15.r),
                  child: Stack(
                    children: [
                      Container(
                        color: AppColors.primary,
                      ),
                      Positioned(
                        top: -163.h,
                        left: -36.w,
                        child: Transform(
                          alignment: Alignment.center,
                          transform: Matrix4.rotationY(-3.1416),
                          child: Image.asset(
                            'assets/images/fries_banner.png',
                            fit: BoxFit.cover,
                            height: 303.h,
                            width: 426.w,
                          ),
                        ),
                      ),
                      Positioned(
                        top: 43.h,
                        left: 15.w,
                        child: RichText(
                          textAlign: TextAlign.start,
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: "About ",
                                style: AppTextStyles.heading.copyWith(
                                  height: 24 / 20,
                                  color: AppColors.white
                                ),
                              ),
                              TextSpan(
                                text: "\nAMburger ",
                                style: AppTextStyles.heading.copyWith(
                                  height: 24 / 20,
                                  color: AppColors.primary
                                ),
                              ),
                            ]
                          ),
                        ),
                      ),

                    ],
                  ),
                ),
              ),
            ),

            SizedBox(height: 30.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
                child: Text(
                  "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged.",
                  style: AppTextStyles.subText.copyWith(height: 22 / 14),
                  textAlign: TextAlign.justify,
                ),
            ),

            SizedBox(height: 40.h),

            Container(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 289.h,
                    // width: 366.w,
                    decoration: BoxDecoration(
                      color: AppColors.aboutbackpic,
                      borderRadius: BorderRadius.all(Radius.circular(15.r)),
                      image: DecorationImage(
                        image: AssetImage('assets/images/about_us_pic.png'),
                        fit: BoxFit.cover,
                      )
                    ),
                  ),
                  SizedBox(height: 30.h),
                  Text("Lorem Ipsum Ambù", style: AppTextStyles.heading,),
                  SizedBox(height: 10.h),
                  Text(
                    "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged.",
                    style: AppTextStyles.subText.copyWith(height: 22 / 14),
                    textAlign: TextAlign.justify,
                  ),                
                ],
              ),
            ),

            SizedBox(height: 40.h),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 289.h,
                    // width: 366.w,
                    decoration: BoxDecoration(
                      color: AppColors.aboutbackpic,
                      borderRadius: BorderRadius.all(Radius.circular(15.r)),
                      image: DecorationImage(
                        image: AssetImage('assets/images/about_us_pic2.jpg'),
                        fit: BoxFit.cover,
                      )
                    ),
                  ),
                  SizedBox(height: 30.h),
                  Text("Lorem Ipsum Ambù", style: AppTextStyles.heading,),
                  SizedBox(height: 10.h),
                  Text(
                    "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged.",
                    style: AppTextStyles.subText.copyWith(height: 22 / 14),
                    textAlign: TextAlign.justify,
                  ),                
                ],
              ),
            ),

            SizedBox(height: 40.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Row(
                children: [
                  Container(
                    height: 30.h,
                    width: 30.w,
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.all(Radius.circular(45.r))
                    ),
                    alignment: Alignment.center,
                    child: Image.asset(
                      'assets/icons/profile_call.png',
                      color: AppColors.white,
                      height: 14.h,
                      width: 14.w,
                    ),
                  ),
                  SizedBox(width: 16.w),
                  Expanded(
                    child: Text('+91 7463828282',
                     style: AppTextStyles.help.copyWith(
                      fontSize: 14,
                      color: AppColors.about
                     ),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 10.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Row(
                children: [
                  Container(
                    height: 34.h,
                    width: 34.w,
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.all(Radius.circular(45.r))
                    ),
                    alignment: Alignment.center,
                    child: Image.asset(
                      'assets/images/email.png',
                      color: AppColors.white,
                      height: 18.h,
                      width: 18.w,
                    ),
                  ),
                  SizedBox(width: 16.w),
                  Expanded(
                    child: Text('examplecompany@gmail.com',
                     style: AppTextStyles.help.copyWith(
                      fontSize: 14,
                      color: AppColors.about
                     ),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 10.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Row(
                children: [
                  Container(
                    height: 34.h,
                    width: 34.w,
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.all(Radius.circular(45.r))
                    ),
                    alignment: Alignment.center,
                    child: Image.asset(
                      'assets/icons/profile_location.png',
                      color: AppColors.white,
                      height: 18.h,
                      width: 18.w,
                    ),
                  ),
                  SizedBox(width: 16.w),
                  Expanded(
                    child: Text("Sandford RoadSandford, Wareham, Dorset BH20 7DD",
                     style: AppTextStyles.help.copyWith(
                      fontSize: 14,
                      color: AppColors.about
                     ),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 30.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Text(
                "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged.",
                style: AppTextStyles.subText.copyWith(height: 22 / 14),
                textAlign: TextAlign.justify,
              ),
            ),

            SizedBox(height: 80.h)

          ],
        ), 
      ),
    );
  }
}
