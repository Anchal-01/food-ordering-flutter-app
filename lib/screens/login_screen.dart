import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../utils/colors.dart';
import '../utils/text_styles.dart';
import '../widgets/custom_textfield.dart';
import '../widgets/custom_button.dart';
import 'forgot_password_screen.dart';
import 'home_screen.dart';
import 'main_navigation_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  int selectedTab = 0; // 0 = Login, 1 = Sign-Up

  @override
  Widget build(BuildContext context) {
    // final size = MediaQuery.of(context).size;
    // final cardHeight = size.height * (367 / 974);
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // ===== TOP CARD =====
            Container(
              width: 414.w,
              // height: 367.h,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(26.r),
                  bottomRight: Radius.circular(26.r),
                ),
                boxShadow: [
                  BoxShadow(
                    offset: const Offset(0, 4),     
                    blurRadius: 30,                 
                    spreadRadius: 0,                
                    color: Colors.black.withValues(alpha: 0.06), 
                  ),
                ],
              ),
              child: Padding(
                padding: EdgeInsets.only(
                  top: 86.h, 
                  left: 57.w,
                  right: 57.w,
                ),
                child: Column(
                  children: [
                    Image.asset(
                      'assets/images/Logo-ufficiale-Ambu-1.png',
                      height: 59.h,
                      width: 200.w,
                      fit: BoxFit.contain,
                    ),

                    SizedBox(height: 45.h),

                    SizedBox(
                      // width: 188.w,
                      child: Text(
                      "Welcome Back!",
                      style: AppTextStyles.heading.copyWith(
                        height: 16 / 20,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    ),

                    SizedBox(height: 24.h),

                    SizedBox(
                      width: 300.w,
                      child: Text(
                        "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
                        textAlign: TextAlign.center,
                        style: AppTextStyles.subText.copyWith(
                          // height: 32 / 14,
                        ),
                    ),
                    ),

                    SizedBox(height: 65.h),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildTab("Login", 0),
                        SizedBox(width: 20.w),
                        _buildTab("Sign-Up", 1),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 32.h),

            // ===== FORM SECTION =====
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Column(
                children: [
                  if (selectedTab == 0) ...[
                    const CustomTextField(
                      label: "Email Address",
                      hint: "Enter email address",
                    ),

                    SizedBox(height: 30.h),

                    const CustomTextField(
                      label: "Password",
                      hint: "Enter password",
                      obscure: true,
                      suffixIcon: Icon(Icons.visibility_off, color: AppColors.primary),
                    ),

                    SizedBox(height: 5.h),

                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder:(_) => const ForgotPasswordScreen(),
                            ),
                          );
                        },
                        child: const Text("Forgot passcode?",
                        style: TextStyle(color: AppColors.primary), 
                        ),
                      ),
                    ),

                    SizedBox(height: 16.h),

                    CustomButton(
                      text: "Log In", onTap: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (_) => const MainNavigationScreen()),
                        );
                      },
                    ),
                  ],

                  if (selectedTab == 1) ...[
                    const CustomTextField(
                      label: "Full Name",
                      hint: "Enter full name",
                    ),

                    SizedBox(height: 20.h),

                    const CustomTextField(
                      label: "Email Address",
                      hint: "Enter email address",
                    ),

                    SizedBox(height: 20.h),

                    const CustomTextField(
                      label: "Phone Number",
                      hint: "Enter phone number",
                      obscure: true,
                    ),

                    SizedBox(height: 20.h),

                    const CustomTextField(
                      label: "Password",
                      hint: "Enter password",
                      obscure: true,
                    ),

                    // const SizedBox(height: 24),
                    SizedBox(height: 40.h),

                    CustomButton(
                      text: "Sign Up",
                      onTap: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (_) => const HomeScreen()),
                        );
                      },
                    ),
                  ],

                  SizedBox(height: 24.h),

                  Text("Or", style: AppTextStyles.heading.copyWith(color: AppColors.textSecondary)),

                  SizedBox(height: 16.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _socialIcon('assets/icons/facebook.png', iconColor: AppColors.blue),
                      SizedBox(width: 16.w),
                      _socialIcon('assets/icons/google.png'),
                      SizedBox(width: 16.w),
                      _socialIcon('assets/icons/apple.png'),
                    ],
                  ),

                  SizedBox(height: 80.h),

                  RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: selectedTab == 0
                          ? "You don't have an account yet? "
                          : "Already have an account? ",
                          style: AppTextStyles.subText.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                        TextSpan(
                          text: selectedTab == 0 ? "Sign-Up" : "Login",
                          style: AppTextStyles.subText.copyWith(
                            color: AppColors.primary, 
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 30.h), 
                ],
              ), 
            ),
          ],
        ),
      ),
    );
  }

  // ===== TAB WIDGET =====
  Widget _buildTab(String text, int index) {
    // final size = MediaQuery.of(context).size;
    final isActive = selectedTab == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedTab = index;
        });
      },
      child: Column(
        children: [
          Text(
            text,
            style: AppTextStyles.activeTab.copyWith(
              color: isActive
                  ? AppColors.primary
                  : AppColors.textSecondary,
            ),
          ),
          SizedBox(height: 20.h),
          if (isActive)
            Container(
              width: 120.w,
              height: 6.h,
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(40.r),
              ),
            ),
        ],
      ),
    );
  }

  Widget _socialIcon(String path, {Color? iconColor}) {
    return Container(
      width: 44.w,
      height: 44.h,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 8,
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Image.asset(path, color: iconColor),
      ),
    );
  }
}
