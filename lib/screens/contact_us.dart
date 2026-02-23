import 'package:abmu_app/utils/text_styles.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/material.dart';
import '../utils/colors.dart';
import '../widgets/custom_textfield.dart';
import '../widgets/custom_button.dart';
import 'home_screen.dart';

class ContactUs extends StatefulWidget {
  const ContactUs({super.key});

  @override
  State<ContactUs> createState() => _ContactUsState();
}

class _ContactUsState extends State<ContactUs> {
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

                    Text("Contact Us", style: AppTextStyles.heading,)
                  ],
                ),
              ),
            ),

            SizedBox(height: 56.h),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Column(
                children: [
                  const CustomTextField(
                    label: "Name",
                    hint: "Enter name",
                  ),

                  SizedBox(height: 30.h),

                  const CustomTextField(
                    label: "Email Address",
                    hint: "Enter email address",
                  ),

                  SizedBox(height: 30.h),

                  const CustomTextField(
                    label: "Phone Number",
                    hint: "Enter phone number",
                  ),

                  SizedBox(height: 30.h),

                  const CustomTextField(
                      label: "Message",
                      hint: "Type message",
                      maxLines: 5,
                    ),  

                  SizedBox(height: 40.h),

                  CustomButton(
                    text: "Send",
                    onTap: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => const HomeScreen()),
                      );
                    },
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
