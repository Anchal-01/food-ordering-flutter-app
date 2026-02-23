import 'package:abmu_app/utils/text_styles.dart';
import 'package:abmu_app/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../utils/colors.dart';
// import '../widgets/boxed_nav_icon.dart';
import '../widgets/delete_account.dart';
import '../widgets/delivery_option.dart';
import 'shipping_billing.dart';

enum DeliveryType { pickup, freeDelivery }
class CartProduct extends StatefulWidget {
  const CartProduct({super.key});


  @override
  State<CartProduct> createState() => _CartProductState();
}

class _CartProductState extends State<CartProduct> {
  // int _currentIndex = 2;
  DeliveryType _selectedDelivery = DeliveryType.pickup;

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
            SizedBox(height: 26.h),

            Stack(
              children: [
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 24.w),
                  padding: EdgeInsets.all(20.w),
                  // height: 195.h,
                  // width: 366.w,
                  decoration: BoxDecoration(
                    color: AppColors.cardBackground,
                    borderRadius: BorderRadius.all(Radius.circular(15.r)),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // LEFT IMAGE
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10.r),
                        child: Image.asset(
                          "assets/images/luger_burger.png",
                          width: 100.w,
                          height: 80.h,
                          fit: BoxFit.contain,
                        ),
                      ),
                      SizedBox(width: 14.w),
                      //RIGHT TEXTS
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Luger Burger", style: AppTextStyles.labelText,),
                            SizedBox(height: 8.h),
                            Text("pollo Fritto 100g, insalata, mayo", style: AppTextStyles.subText),
                            SizedBox(height: 12.h),

                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "Menu Large",
                                  style: AppTextStyles.verifyCode.copyWith(fontSize: 14),
                                ),
                                Text(
                                  "10.90",
                                  style: AppTextStyles.activeTab.copyWith(fontSize: 14),
                                ),
                              ],
                            ),
                            SizedBox(height: 12.h),

                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text("10.90", style: AppTextStyles.heading.copyWith(color: AppColors.primary)),

                                Container(
                                  padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                                  decoration: BoxDecoration(
                                    color: AppColors.textSecondary,
                                    borderRadius: BorderRadius.circular(30.r)
                                  ),
                                  child: Row(
                                    children: [
                                      const Icon(Icons.remove, color: AppColors.white, size: 16),
                                      SizedBox(width: 10.w),
                                      Text("1", style: AppTextStyles.notification.copyWith(color: AppColors.primary)),
                                      SizedBox(width: 10.w),
                                      const Icon(Icons.add, color: AppColors.white, size: 16),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                Positioned(
                  top: 0,
                  right: 24.w,
                  child: GestureDetector(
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
                        'assets/images/delete_product.png',
                         color: AppColors.white,
                         height: 16.h,
                         width: 16.w,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20.h),
            Stack(
              children: [
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 24.w),
                  padding: EdgeInsets.all(20.w),
                  // height: 195.h,
                  // width: 366.w,
                  decoration: BoxDecoration(
                    color: AppColors.cardBackground,
                    borderRadius: BorderRadius.all(Radius.circular(15.r)),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // LEFT IMAGE
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10.r),
                        child: Image.asset(
                          "assets/images/luger_burger.png",
                          width: 100.w,
                          height: 80.h,
                          fit: BoxFit.contain,
                        ),
                      ),
                      SizedBox(width: 14.w),
                      //RIGHT TEXTS
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Luger Burger", style: AppTextStyles.labelText,),
                            SizedBox(height: 8.h),
                            Text("pollo Fritto 100g, insalata, mayo", style: AppTextStyles.subText),
                            SizedBox(height: 12.h),

                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "Menu Large",
                                  style: AppTextStyles.verifyCode.copyWith(fontSize: 14),
                                ),
                                Text(
                                  "10.90",
                                  style: AppTextStyles.activeTab.copyWith(fontSize: 14),
                                ),
                              ],
                            ),
                            SizedBox(height: 12.h),

                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text("10.90", style: AppTextStyles.heading.copyWith(color: AppColors.primary)),

                                Container(
                                  padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                                  decoration: BoxDecoration(
                                    color: AppColors.textSecondary,
                                    borderRadius: BorderRadius.circular(30.r)
                                  ),
                                  child: Row(
                                    children: [
                                      const Icon(Icons.remove, color: AppColors.white, size: 16),
                                      SizedBox(width: 10.w),
                                      Text("1", style: AppTextStyles.notification.copyWith(color: AppColors.primary)),
                                      SizedBox(width: 10.w),
                                      const Icon(Icons.add, color: AppColors.white, size: 16),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                Positioned(
                  top: 0,
                  right: 24.w,
                  child: GestureDetector(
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
                        'assets/images/delete_product.png',
                         color: AppColors.white,
                         height: 16.h,
                         width: 16.w,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: 40.h),

            Container(
              height: 420.h,
              width: 414.w,
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Column(
                // crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Delivery", textAlign: TextAlign.start, style: AppTextStyles.heading.copyWith(fontSize: 18)),
                  SizedBox(height: 20.h),

                  DeliveryOption(
                    title: "Pick Up",
                    isSelected: _selectedDelivery == DeliveryType.pickup,
                    onTap: () {
                      setState(() {
                        _selectedDelivery = DeliveryType.pickup;
                      });
                    },
                  ),

                  SizedBox(height: 16.h),
                  DeliveryOption(
                    title: "Free Delivery",
                    isSelected: _selectedDelivery == DeliveryType.freeDelivery,
                    onTap: () {
                      setState(() {
                        _selectedDelivery = DeliveryType.freeDelivery;
                      });
                    },
                  ),
                  SizedBox(height: 40.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: "Total",
                              style: AppTextStyles.profile.copyWith(color: AppColors.black),
                            ),
                            TextSpan(
                              text: " (2 items)",
                              style: AppTextStyles.hint.copyWith(fontSize: 12),
                            ),
                          ],
                        ),
                      ),
                      Text("36.80", style: AppTextStyles.heading.copyWith(color: AppColors.primary),)
                    ],
                  ),
                  SizedBox(height: 70.h),
                  CustomButton(
                    text: "checkout",
                    onTap: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => const ShippingBilling()),
                      );
                    },
                  ),
                ],
                // children: [
                //   Text("Promo Code", style: AppTextStyles.heading.copyWith(fontSize: 18)),
                //   SizedBox(height: 16.h),

                //   Container(
                //     width: 366.w,
                //     height: 60.h,
                //     padding: EdgeInsets.symmetric(horizontal: 20.w),
                //     decoration: BoxDecoration(
                //       borderRadius: BorderRadius.circular(15.r), 
                //       color: AppColors.textLight
                //     ),
                //     child: Row(
                //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //       children: [
                //         // Text("data", style: AppTextStyles.heading),
                //         TextField(
                //           decoration: InputDecoration(
                //             filled: true,
                //             fillColor: AppColors.textSecondary.withValues(alpha: 0.3),
                //             hintText: "Enter coupon code here",
                //             hintStyle: AppTextStyles.subText.copyWith(color: AppColors.textSecondary),
                //             // contentPadding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 18.h),
                //             border: OutlineInputBorder(
                //               borderRadius: BorderRadius.circular(15.r),
                //               borderSide: BorderSide.none,
                //             ),
                //           ),
                //         ),
                //         SizedBox(width: 15.w),
                //         Text("Apply", style: AppTextStyles.activeTab.copyWith(fontSize: 16),)
                //       ],
                //     ),
                //   ),
                   
                // ],
              ),
            ),

          ],
        ), 
        
      ),
      // bottomNavigationBar: BottomNavigationBar(
      //   currentIndex: _currentIndex,
      //   onTap: (index) {
      //     setState(() {
      //       _currentIndex = index;
      //     });
      //   },
      //   backgroundColor: AppColors.white,
      //   selectedItemColor: AppColors.primary,
      //   unselectedItemColor: AppColors.bottomnav,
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
}
