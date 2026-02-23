import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../utils/colors.dart';
import '../widgets/auth_card.dart';
import '../widgets/custom_textfield.dart';
import '../widgets/custom_button.dart';
import 'login_screen.dart';

class ChangePasswordScreen extends StatelessWidget {
  const ChangePasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        child: Column(
          children: [
             // TOP CARD
            AuthCard(
              title: "Change Password",
              subtitle: "Lorem ipsum dolor sit amet, consectetur adipiscing elit.",
              cardHeight: 214.h,
            ),

            SizedBox(height: 50.h),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Column(
                children: [
                  const CustomTextField(
                    label: "Old Password",
                    hint: "Enter Old Password",
                    obscure: true,
                    suffixIcon: Icon(Icons.visibility_off, color: AppColors.primary),
                  ),

                  SizedBox(height: 40.h),

                  const CustomTextField(
                    label: "New Password",
                    hint: "Enter New Password",
                    obscure: true,
                    suffixIcon: Icon(Icons.visibility_off, color: AppColors.primary),
                  ),

                  SizedBox(height: 40.h),

                  const CustomTextField(
                    label: "Confirm Password",
                    hint: "Enter Confirm Password",
                    obscure: true,
                    suffixIcon: Icon(Icons.visibility_off, color: AppColors.primary),
                  ),

                  SizedBox(height: 50.h),
                  
                  CustomButton(
                    text: "Save",
                    onTap: () {
                      Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder:(_) => const LoginScreen(),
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
