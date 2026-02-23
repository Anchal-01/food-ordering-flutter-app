import 'package:abmu_app/utils/text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../utils/colors.dart';
import '../widgets/custom_button.dart';
import '../widgets/boxed_nav_icon.dart';
import 'menu_screen.dart';

class EmptyCart extends StatefulWidget {
  const EmptyCart({super.key});

  @override
  State<EmptyCart> createState() => _EmptyCartState();
}

class _EmptyCartState extends State<EmptyCart> {
  int _currentIndex = 2;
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
                    Text("My Cart", style: AppTextStyles.heading,)
                  ],
                ),
              ),
            ),

            SizedBox(height: 120.h),
            Container(
              height: 469.h,
              width: 346.w,
              padding: EdgeInsets.symmetric(horizontal: 34.w),
              decoration: BoxDecoration(
                color: AppColors.cardBackground,
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: Container(
                height: 329.h,
                width: 300.w,
                margin: EdgeInsets.symmetric(vertical: 50.h),
                // color: AppColors.textLight,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Image.asset(
                      'assets/images/empty_cart.png',
                      height: 108.h,
                      // width: 115.w,
                    ),
                    SizedBox(height: 40.h),
                    Text(
                      'Your cart is empty',
                      style: AppTextStyles.heading,
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 24.h),
                    Text(
                      'Looks like you haven\'t added anything to your cart yet',
                      style: AppTextStyles.subText.copyWith(color: Colors.black),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 40.h),
                    CustomButton(
                    text: "Add Items",
                    onTap: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => const MenuScreen()),
                      );
                    },
                  ),
                  ],
                ),
              ), 
            ),
            SizedBox(height: 25.h),
          ],
        ), 
        
      ),
           bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        backgroundColor: AppColors.white,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.bottomnav,
        items: [
          BottomNavigationBarItem(
            icon: BoxedNavIcon(
              assetPath: 'assets/icons/home.png',
              isSelected: _currentIndex == 0,
            ),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: BoxedNavIcon(
              assetPath: 'assets/icons/offers.png',
              isSelected: _currentIndex == 1,
            ),
            label: "Offers",
          ),
          BottomNavigationBarItem(
            icon: BoxedNavIcon(
              assetPath: 'assets/icons/cart.png',
              isSelected: _currentIndex == 2,
            ),
            label: "Cart",
          ),
          BottomNavigationBarItem(
            icon: BoxedNavIcon(
              assetPath: 'assets/icons/orders.png',
              isSelected: _currentIndex == 3,
            ),
            label: "My Order",
          ),
          BottomNavigationBarItem(
            icon: BoxedNavIcon(
              assetPath: 'assets/icons/profile.png',
              isSelected: _currentIndex == 4,
            ),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}
