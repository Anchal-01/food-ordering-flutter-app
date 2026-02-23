import 'package:abmu_app/screens/verification_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../utils/colors.dart';
import '../widgets/auth_card.dart';
import '../widgets/custom_textfield.dart';
import '../widgets/custom_button.dart';

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        child: Column(
          children: [
             // TOP CARD
            AuthCard(
              title: "Forgot Password?",
              subtitle: "Enter your email address and we’ll send you a reset link.",
              cardHeight: 214.h,
            ),

            SizedBox(height: 50.h),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Column(
                children: [
                  const CustomTextField(
                    label: "Email Address",
                    hint: "Enter email address",
                  ),

                  SizedBox(height: 40.h),

                  CustomButton(
                    text: "Send",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder:(_) => const VerificationScreen(),
                        ),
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
