import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:abmu_app/utils/text_styles.dart';
import '../utils/colors.dart';
import '../widgets/delete_account.dart';
import 'change_password.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  @override
  Widget build(BuildContext context) {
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
                    Text("Settings", style: AppTextStyles.heading,)
                  ],
                ),
              ),
            ),
            SizedBox(height: 20.h),
            Padding(
              padding: EdgeInsets.only(left: 24.w, right: 24.w, top: 19.h),
              child: Column(
                children: [
                  menuItem(
                    title: 'Change password',
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => const ChangePasswordScreen()));
                    },
                  ),
                  Container(
                    height: 70.h,
                    width: 366.w,
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    decoration: BoxDecoration(
                      color: AppColors.cardBackground,
                      borderRadius: BorderRadius.circular(15.r),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Push notifications',
                            style: AppTextStyles.help.copyWith(color: AppColors.black),
                          ),
                        ),
                        // SizedBox(width: ,)
                         const Icon(
                          Icons.notifications,
                          size: 18,
                          color: AppColors.primary,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20.h),
                  menuItem(
                    title: 'Delete Account',
                    onTap: () {
                      showModalBottomSheet(
                        context: context,
                        backgroundColor: Colors.transparent, // Important
                        isScrollControlled: true,
                        builder: (context) {
                          return const DeleteAccountSheet();
                        },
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

     // ===== MENU ITEM =====
 Widget menuItem({
  // required String image,
  required String title,
  required VoidCallback? onTap,
 }) {
  return InkWell(
    borderRadius: BorderRadius.circular(15.r),
    onTap: onTap,
    child: Container(
      height: 70.h,
      width: 366.w,
      margin: EdgeInsets.only(bottom: 20.h),
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: AppTextStyles.help
            ),
          ),

          const Icon(
            Icons.arrow_forward_ios,
            size: 18,
            color: AppColors.primary,
          ),
        ],
      ),
    ),
  );
}
}