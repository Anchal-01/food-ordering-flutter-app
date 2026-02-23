import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../utils/colors.dart';
import '../utils/text_styles.dart';

class AuthCard extends StatelessWidget {
  final String title;
  final String subtitle;
  // final String buttonText;
  // final VoidCallback onButtonPressed;
  final double cardHeight;
  final Widget? child; // for email / OTP / password fields

  const AuthCard({
    super.key,
    required this.title,
    required this.subtitle,
    // required this.buttonText,
    // required this.onButtonPressed,
    required this.cardHeight,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    // final size = MediaQuery.of(context).size;
    // final cardHeight = size.height * (214 / 896);

    return Container(
      width: double.infinity,
      height: cardHeight,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(20),
          bottomRight: Radius.circular(20),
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
      child: Stack(
        children: [
          Positioned(
            top: 86.h, 
            width:300.h,
            left: 57.h,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  title,
                  style: AppTextStyles.heading,
                  textAlign: TextAlign.center,
                ),

                SizedBox(height: 24.h),

                Text(
                  subtitle,
                  style: AppTextStyles.subText,
                  textAlign: TextAlign.center,
                ),
              ],  
            ),
          ),
        ],
      ),
    );
  }
}
