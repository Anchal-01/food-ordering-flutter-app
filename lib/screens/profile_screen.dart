import 'package:abmu_app/screens/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../utils/colors.dart';
import '../utils/text_styles.dart';
// import '../widgets/boxed_nav_icon.dart';
import '../widgets/home_drawer.dart';
import '../widgets/custom_button.dart';
import 'help_and_support.dart';
import 'settings.dart';
import 'order_history.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // int _currentIndex = 4;
  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:  AppColors.background,
      endDrawer: const HomeDrawer(),
      body: SingleChildScrollView(
        child: Column(
          // crossAxisAlignment: CrossAxisAlignment.start,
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
                              color: Colors.grey,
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

                    Text("My Profile", style: AppTextStyles.heading,)
                  ],
                ),
              ),
            ),

            SizedBox(height: 26.h),

            Stack(
              children: [
                Container(
                  height: 358.h,
                  width: 366.w,
                  // margin: EdgeInsets.only(
                  //   left: 24.w,
                  // ),
                  padding: const EdgeInsets.only(top: 10, left: 20),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.all(Radius.circular(15.r)),
                  ), 
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 10.h),
                      CircleAvatar(
                        radius: 37.r,
                        backgroundImage: AssetImage('assets/images/profile.png'),
                      ),
                      SizedBox(height: 20.h),
                      Text(
                        "Kapiiiiii",
                        style: AppTextStyles.profile.copyWith(
                          fontSize: 22,
                          color: AppColors.black,
                        ),
                      ),
                      SizedBox(height: 5.h),
                      Text(
                        "kapishsharma@gmail.com",
                        style: AppTextStyles.subText
                      ),
                      SizedBox(height: 19.h),
                      SizedBox(
                        height: 34.h,
                        width: 240.w,
                        child: Row(
                          children: [
                            Container(
                              height: 34.h,
                              width: 34.w,
                              decoration: BoxDecoration(
                                color: AppColors.primary,
                                borderRadius: BorderRadius.all(Radius.circular(45.r))
                              ),
                              alignment: Alignment.center,
                              child: Image.asset(
                                'assets/icons/profile_call.png',
                                color: AppColors.white,
                                height: 14.h,
                                width: 14.w,
                              ),
                            ),
                            SizedBox(width: 26.w),
                            Expanded(
                              child: Text('+91 7463828282', style: AppTextStyles.hint.copyWith(
                                fontWeight: FontWeight.w500,
                              ), ),
                            ),
                          ],
                        ),
                      ),
                      
                      SizedBox(height: 16.h),
                      SizedBox(
                        height: 44.h,
                        width: 316.w,
                        child: Row(
                          children: [
                            Container(
                              height: 34.h,
                              width: 34.w,
                              decoration: BoxDecoration(
                                color: AppColors.primary,
                                borderRadius: BorderRadius.all(Radius.circular(45.r))
                              ),
                              alignment: Alignment.center,
                              child: Image.asset(
                                'assets/icons/profile_location.png',
                                color: AppColors.white,
                                height: 14.h,
                                width: 14.w,
                              ),
                            ),
                            SizedBox(width: 26.w),
                            Expanded(
                              child: Text('No 15 street off, near sbc hospital, Jaipur', style: AppTextStyles.hint.copyWith(
                                height: 1.3
                              )),
                            ),
                          ],
                        ),
                      ),

                    ],
                  ),         
                ),
                Positioned(
                  top: 0,
                  right: 0,
                  child: GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      width: 40.w,
                      height: 40.h,
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(15.r),
                          topRight: Radius.circular(15.r)
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Image.asset(
                        'assets/icons/edit_profile.png',
                         color: AppColors.white,
                         height: 18.h,
                         width: 18.w,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            
            Padding(
              padding: const EdgeInsets.only(left: 20, right: 24, top: 16),
              child: Column(
                children: [
                  menuItem(
                    image: 'assets/images/profile_orders.png',
                    title: 'Orders',
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => const OrderHistory()));
                    },
                  ),
                  menuItem(
                    image: 'assets/images/profile_help.png',
                    title: 'Help & Support',
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => const HelpSupport()));
                    },
                  ),
                  menuItem(
                    image: 'assets/images/profile_settings.png',
                    title: 'Setting',
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => const SettingsScreen()));
                    },
                  ),
                ],
              ),
            ),

            SizedBox(height: 40.h),
            CustomButton(
              text: "Logout",
              onTap: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginScreen()),
                );
              },
            ),
            SizedBox(height: 135.h),
          ],
        ),
      ),

      // ---------- BOTTOM NAV ----------
      // bottomNavigationBar: BottomNavigationBar(
      //   currentIndex: _currentIndex,
      //   onTap: (index) {
      //     setState(() {
      //       _currentIndex = index;
      //     });
      //   },
      //   backgroundColor: AppColors.white,
      //   selectedItemColor: AppColors.primary,
      //   unselectedItemColor: Colors.grey,
      //   items: [
      //     BottomNavigationBarItem(
      //       icon: BoxedNavIcon(
      //         assetPath: 'assets/icons/home.png',
      //         isSelected: _currentIndex == 0,
      //       ),
      //       label: "Home",
      //     ),
      //     BottomNavigationBarItem(
      //       icon: BoxedNavIcon(
      //         assetPath: 'assets/icons/offers.png',
      //         isSelected: _currentIndex == 1,
      //       ),
      //       label: "Offers",
      //     ),
      //     BottomNavigationBarItem(
      //       icon: BoxedNavIcon(
      //         assetPath: 'assets/icons/cart.png',
      //         isSelected: _currentIndex == 2,
      //       ),
      //       label: "Cart",
      //     ),
      //     BottomNavigationBarItem(
      //       icon: BoxedNavIcon(
      //         assetPath: 'assets/icons/orders.png',
      //         isSelected: _currentIndex == 3,
      //       ),
      //       label: "My Order",
      //     ),
      //     BottomNavigationBarItem(
      //       icon: BoxedNavIcon(
      //         assetPath: 'assets/icons/profile.png',
      //         isSelected: _currentIndex == 4,
      //       ),
      //       label: "Profile",
      //     ),
      //   ],
      // ),
    );
  }

  // ===== MENU ITEM =====
 Widget menuItem({
  required String image,
  required String title,
  required VoidCallback? onTap,
}) {
  return InkWell(
    borderRadius: BorderRadius.circular(15.r),
    onTap: onTap,
    child: Container(
      height: 70,
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15.r),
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
            height: 26.h,
            width: 26.w,
            // decoration: BoxDecoration(
            // ),
            alignment: Alignment.center,
            child: Image.asset(
              image,
              height: 26.h,
              width: 26.w,
              color: AppColors.primary,
            ),
          ),

          const SizedBox(width: 14),

          // Text
          Expanded(
            child: Text(
              title,
              style: AppTextStyles.profile.copyWith(
                color: Colors.black,
                fontSize: 14,
                fontWeight: FontWeight.w500
              ),
            ),
          ),

          // Arrow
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
