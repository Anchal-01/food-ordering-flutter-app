import 'package:abmu_app/utils/text_styles.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/material.dart';
import '../utils/colors.dart';
import 'item_details.dart';

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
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

                    Text("Menu", style: AppTextStyles.heading,)
                  ],
                ),
              ),
            ),

            SizedBox(height: 26.h),

            Padding(
              padding: const EdgeInsets.only(left: 24, right: 24, top: 16),
              child: Column(
                children: [
                  menuItem(
                    image: 'assets/images/luger_burger.png',
                    title: 'Luger Burger',
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => const ItemDetails()));
                    }
                  ),
                  menuItem(
                    image: 'assets/images/le_burger.png',
                    title: 'Le Pigeon Burger',
                    onTap: () {}
                  ),
                   menuItem(
                    image: 'assets/images/double_burger.png',
                    title: 'Double Animal Style',
                    onTap: () {}
                  ),
                  menuItem(
                    image: 'assets/images/original_burger.png',
                    title: 'The Original Burger',
                    onTap: () {}
                  ),
                   menuItem(
                    image: 'assets/images/whiskey_burger.png',
                    title: 'Whiskey King Burger',
                    onTap: () {}
                  ),
                   menuItem(
                    image: 'assets/images/company_burger.png',
                    title: 'The Company Burger',
                    onTap: () {}
                  ),
                ],
              ),
            ),
          ],
        ),
        
        
      ),
    );
  }

  Widget menuItem({
    required String image,
    required String title,
    required VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16.r),
      child:Container(
        height: 90.h,
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              height: 56.h,
              width: 56.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.primary, width: 2.w),
                image: DecorationImage(
                  image: AssetImage(image),
                  fit: BoxFit.cover,
                ),
              ),
            ),

            SizedBox(width: 14.w),

            Expanded(
              child: Text(
                title,
                style: AppTextStyles.labelText.copyWith(
                  color: AppColors.black,
                  fontSize: 14,
                  height: 14 / 16,
                ),
              ),
            ),

            const Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: AppColors.primary,
            ),
          ],
        ),
      ),
    );
  }
}
