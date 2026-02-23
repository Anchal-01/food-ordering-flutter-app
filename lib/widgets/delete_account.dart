import 'package:abmu_app/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:abmu_app/utils/text_styles.dart';
import 'package:abmu_app/screens/login_screen.dart';
class DeleteAccountSheet extends StatelessWidget {
  const DeleteAccountSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 301.h,
      width: 414.w,
      padding: EdgeInsets.only(left: 34.w, right: 34.w, top: 50.h),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(50.r),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(
            'assets/images/delete_account.png',
            width: 50.w,
            height: 50.h,
          ),
          SizedBox(height: 20.h),
          Text(
            "Delete Account",
            style: AppTextStyles.heading.copyWith(fontSize: 18),
          ),

          SizedBox(height: 10.h),

          Text(
            "Are you sure want to delete your account?",
            style: AppTextStyles.subText.copyWith(fontSize: 16, letterSpacing: 0.0),
            textAlign: TextAlign.center,
          ),

          SizedBox(height: 25.h),

          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(40),
                    ),
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text(
                    "Cancel",
                    style: AppTextStyles.button.copyWith(fontSize: 13),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              SizedBox(width: 15.w),
              Expanded(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.textSecondary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(40),
                    ),
                  ),
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => const LoginScreen()),
                    );
                  },
                  child: Text(
                    "Yes, Delete",
                    style: AppTextStyles.button.copyWith(fontSize: 13),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
