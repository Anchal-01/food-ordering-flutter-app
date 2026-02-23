import 'package:abmu_app/screens/home_screen.dart';
import 'package:abmu_app/screens/login_screen.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/material.dart';
import '../utils/colors.dart';
import '../utils/text_styles.dart';
import 'package:abmu_app/screens/contact_us.dart';
import 'package:abmu_app/screens/about_us.dart';
import 'package:abmu_app/screens/profile_screen.dart';
// import 'package:abmu_app/screens/my_order.dart';
import 'package:abmu_app/screens/empty_cart.dart';

class HomeDrawer extends StatelessWidget {
  const HomeDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    // final size = MediaQuery.of(context).size;

    return Drawer(
      width: 260.w,
      backgroundColor: AppColors.white,
        child: Column(
          children: [
          // ===== TOP RED PROFILE SECTION =====
            Container(
              height: 221.h,
              width: 240.w,
              margin: EdgeInsets.only(
                top: 10,
                left: 5,
                right: 5,
              ),
              padding: const EdgeInsets.only(
                // top: 10,
                left: 13,
              ),
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.only(
                  bottomRight: Radius.circular(30.r),
                  bottomLeft: Radius.circular(30.r),
                  topLeft: Radius.circular(30.r)
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Align(
                    alignment: Alignment.topRight,
                    child: GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        width: 30.w,
                        height: 30.h,
                        decoration: BoxDecoration(
                          color: AppColors.textSecondary,
                          borderRadius: BorderRadius.only(
                            bottomLeft: Radius.circular(15.r)
                          ),
                        ),
                        child: const Icon(Icons.close, color: AppColors.white, size: 20),
                      ),
                    ),
                  ),
                  SizedBox(height: 10.h),
                  CircleAvatar(
                    radius: 37.r,
                    backgroundImage: AssetImage('assets/images/profile.png'),
                  ),
                  SizedBox(height: 16.h),
                  Text(
                    "Kapiiiiii",
                    style: AppTextStyles.profile,
                  ),
                  SizedBox(height: 5.h),
                  Text(
                    "kapishsharma@gmail.com",
                    style: AppTextStyles.subText.copyWith(
                      color: AppColors.bottomnav,
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 16.h),

            // ===== MENU ITEMS =====
            _drawerItem(context, "Home", Icons.home, () {
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const HomeScreen()),);
            },),
            _drawerItem(context, "My Profile", Icons.person, () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const ProfileScreen()),);
            },),
             _drawerItem(context, "About Us", Icons.info, () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const AboutUs()),);
            },),
             _drawerItem(context, "My Order", Icons.receipt_long, () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const EmptyCart()),);
            },),
            _drawerItem(context, "Contact Us", Icons.call, () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const ContactUs()),);
            },),
            _drawerItem(context, "Logout", Icons.logout, () {
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const LoginScreen()),);
            },),
          ],
        ),
      // ),
    );
  }

  Widget _drawerItem(BuildContext context, String title, IconData icon, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: AppColors.primary),
      title: Text(
        title,
        style: AppTextStyles.labelText.copyWith(fontSize: 14),
      ),
      onTap: () {
        Navigator.pop(context);
        onTap();
      },
    );
  }
}
