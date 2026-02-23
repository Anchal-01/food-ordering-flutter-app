import 'package:flutter/material.dart';
import 'colors.dart';

class AppTextStyles {
  static const heading = TextStyle(
    fontFamily: 'Rammetto One',
    fontSize: 20,
    fontWeight: FontWeight.w400,
    color: AppColors.black,
    // height: 1.0,
    letterSpacing: 0.0,
  );

  static const subText = TextStyle(
    fontFamily: 'Poppins',
    fontWeight: FontWeight.w400,
    fontSize: 14,
    color: AppColors.textLight,
    // height : 1.5,
  );

  static const activeTab = TextStyle(
    fontFamily: 'Rammetto One',
    fontSize: 18,
    fontWeight: FontWeight.w400,
    color: AppColors.primary,
    height: 1.0,
  );

  static const labelText = TextStyle(
    fontFamily: 'Rammetto One',
    fontWeight: FontWeight.w400,
    fontSize: 16,
    color: AppColors.textSecondary,
    height: 1.0,
    letterSpacing: 0.0,
  );

  static const hint = TextStyle(
    fontFamily: 'Poppins',
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: AppColors.textLight,
    height: 1.0,
  );

  static const verifyCode = TextStyle(
    fontFamily: 'Poppins',
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: AppColors.black,
  );

  static const button = TextStyle(
    fontFamily: 'Rammetto One',
    fontSize: 18,
    fontWeight: FontWeight.w400,
    color: AppColors.white,
    letterSpacing: 0.0,
    height: 32 / 18,
  );
  static const profile = TextStyle(
    fontFamily: 'Poppins',
    fontSize: 18,
    fontWeight: FontWeight.w700,
    color: AppColors.white,
  );

  static const notification = TextStyle(
    fontFamily: 'Poppins',
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.textSecondary,
    height: 1.0,
  );
  static const help = TextStyle(
    fontFamily: 'Poppins',
    fontSize: 18,
    fontWeight: FontWeight.w500,
    color: AppColors.helpSubText,
  );
}
