import 'package:abmu_app/utils/colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/material.dart';
import 'package:abmu_app/utils/text_styles.dart';

class HelpSupport extends StatefulWidget {
  const HelpSupport({super.key});

  @override
  State<HelpSupport> createState() => _HelpSupportState();
}

class _HelpSupportState extends State<HelpSupport> {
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
                    Text("Help & Support", style: AppTextStyles.heading,)
                  ],
                ),
              ),
            ),
            SizedBox(height: 30.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: SizedBox(
                height: 150.h,
                width: 366.w,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10.r),
                  child: Stack(
                  children: [
                    Container(
                      color: AppColors.primary,
                    ),
                    Positioned(
                      top: -24.h,
                      left: -4.w,
                      right: 0.w,
                      child: Image.asset(
                        'assets/images/help_banner.png',
                        width: 377.w,
                        height: 251.h,
                        // fit: BoxFit.cover,
                      ),
                    ),
                    Positioned(
                      left: 20.w,
                      top: 25.h,
                      child: RichText(
                        text: TextSpan(
                          text: 'Help &\nSupport',
                          style: AppTextStyles.heading.copyWith(
                            color: AppColors.cardBackground,
                            fontSize: 24,
                          )
                        ),
                      ),
                    ),
                  ],
                ),
                ),
              ),
            ),
            SizedBox(height: 30.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: SizedBox(
                height: 164.h,
                width: 366.w,
                child: Text(
                  '''Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, it has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged.''',
                  style: AppTextStyles.subText,
                ),
              ),
            ),
            SizedBox(height: 20.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: SizedBox(
                // height: 14.h,
                width: 366.w,
                child: Text(
                  'What is Lorem Ipsum?',
                  style: AppTextStyles.activeTab.copyWith(
                    color: AppColors.helpSubText,
                    height: 24 / 18,
                  ),
                ),
              ),
            ),
            SizedBox(height: 20.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: SizedBox(
                height: 164.h,
                width: 366.w,
                child: Text(
                  '''Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, it has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged.''',
                  style: AppTextStyles.subText,
                ),
              ),
            ),
            SizedBox(height: 20.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: SizedBox(
                height: 164.h,
                width: 366.w,
                child: Text(
                  '''Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, it has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged.''',
                  style: AppTextStyles.subText,
                ),
              ),
            ),
             SizedBox(height: 20.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: SizedBox(
                // height: 14.h,
                width: 366.w,
                child: Text(
                  'FAQ',
                  style: AppTextStyles.activeTab.copyWith(
                    color: AppColors.helpSubText,
                    height: 24 / 18,
                  ),
                ),
              ),
            ),
            SizedBox(height: 20.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Container(
                height: 260.h,
                width: 366.w,
                decoration: BoxDecoration(
                  color: AppColors.cardBackground,
                  borderRadius: BorderRadius.circular(15.r),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 272.w,
                          margin: const EdgeInsets.only(left: 19, top: 20),
                          // height: 13.h,
                          child: Text(
                            'Why Lorem lpsum is dummy?',
                            style: AppTextStyles.help.copyWith(
                              letterSpacing: 0.0
                            ),
                          ),
                        ),
                        SizedBox(width: 15.w),
                        const Icon(
                          Icons.add,
                          size: 18,
                          // fontWeight: FontWeight.w400,
                          color: AppColors.primary,
                        ),
                      ],
                    ),
                    SizedBox(
                      // height: 120.h,
                      width: 327.w,
                      child: Text(
                        '''Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.''',
                        style: AppTextStyles.subText.copyWith(
                          color: AppColors.helpFaq,
                          letterSpacing: 0.0,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.only(left: 23, right: 24, top: 19),
              child: Column(
                children: [
                  menuItem(
                    title: 'What is Viral Pitch?',
                    onTap: () {
                      // Navigator.push(context, MaterialPageRoute(builder: (_) => const OrdersScreen()));
                    },
                  ),
                  menuItem(
                    title: 'What is Viral Pitch?',
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => const HelpSupport()));
                    },
                  ),
                  menuItem(
                    title: 'What is Viral Pitch?',
                    onTap: () {
                      // Navigator.push(context, MaterialPageRoute(builder: (_) => const SettingsScreen()));
                    },
                  ),
                ],
              ),
            ),
            SizedBox(height: 26.h),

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
      height: 70,
      width: 366.w,
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.symmetric(horizontal: 16),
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
            Icons.add,
            size: 18,
            color: AppColors.primary,
          ),
        ],
      ),
    ),
  );
}

}