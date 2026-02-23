// import 'package:abmu_app/widgets/otp_input.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pinput/pinput.dart';
import 'reset_password_screen.dart';
import '../utils/colors.dart';
import '../widgets/auth_card.dart';
import '../widgets/custom_button.dart';
import '../utils/text_styles.dart';

class VerificationScreen extends StatelessWidget {
  const VerificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final defaultPinTheme = PinTheme(
      width: 50.w,
      height: 50.h,
      textStyle: AppTextStyles.verifyCode,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(50.r),
        border: Border.all(
          color: AppColors.textSecondary.withValues(alpha: 0.3),
        ),
      ),
    );


    return Scaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        child: Column(
          children: [
             // TOP CARD
            AuthCard(
              title: "Verification",
              subtitle: "We sent verification otp to email@example.com",
              cardHeight: 214.h,
            ),

            SizedBox(height: 50.h),

            Text(
              "Enter Verification Code",
                style: AppTextStyles.heading.copyWith(color: AppColors.textSecondary),
                textAlign: TextAlign.center,
            ),

            SizedBox(height: 40.h),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 32.w),
              child: Column(
                children: [
                   Pinput(
                    length: 6,
                    defaultPinTheme: defaultPinTheme,
                    focusedPinTheme: defaultPinTheme.copyWith(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(50.r),
                        border: Border.all(color: AppColors.primary),
                      ),
                    ),
                    submittedPinTheme: defaultPinTheme.copyWith(
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(50.r),
                      ),
                    ),
                    onCompleted: (pin) {
                      debugPrint("Entered OTP: $pin");
                    },
                  ),
                  // OtpInput(),

                  SizedBox(height: 40.h),

                  CustomButton(
                    text: "Verify",
                    onTap: () {
                      Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder:(_) => const ResetPasswordScreen(),
                            ),
                          );
                    },
                  ),
                ],
              ),
            ),
            
            SizedBox(height: 20.h),

            RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                children: [
                  TextSpan(
                    text: "Didn't receive the otp? ",
                    style: AppTextStyles.subText.copyWith(
                      fontWeight: FontWeight.w500,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  TextSpan(
                    text: "Resend",
                    style: AppTextStyles.subText.copyWith(
                      fontWeight: FontWeight.w500,
                      color: AppColors.primary, 
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
        
        
      ),
    );
  }
}
