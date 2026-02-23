import 'package:abmu_app/screens/payment_method.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../utils/colors.dart';
import '../utils/text_styles.dart';
import '../widgets/home_drawer.dart';
import '../widgets/custom_button.dart';
import 'add_address.dart';
import 'edit_address.dart';

class ShippingBilling extends StatefulWidget {
  const ShippingBilling({super.key});

  @override
  State<ShippingBilling> createState() => _ShippingBillingState();
}

class _ShippingBillingState extends State<ShippingBilling> {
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

                    Text("Shipping Address", style: AppTextStyles.heading,)
                  ],
                ),
              ),
            ),

            SizedBox(height: 26.h),

            Stack(
              children: [
                Container(
                  height: 258.h,
                  width: 366.w,
                  margin: EdgeInsets.symmetric(horizontal: 24.w),
                  padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 15.h),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.all(Radius.circular(20.r)),
                  ), 
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 10.h),
                      Row(
                        children: [
                          Image.asset(
                            'assets/images/office.png',
                            height: 30.h,
                            width: 30.w,
                            // fit: BoxFit.cover,
                          ),
                          SizedBox(width: 27.w),
                          Text('Offce', style: AppTextStyles.verifyCode),
                        ],
                      ),
                      SizedBox(height: 10.h),
                      Divider(
                        color: AppColors.textLight,
                        thickness: 1,
                      ),
                      SizedBox(height: 10.h),
                      Text(
                        "Kapiiiiii",
                        style: AppTextStyles.verifyCode,
                      ),
                      SizedBox(height: 18.h),
                
                      SizedBox(
                        height: 24.h,
                        width: 240.w,
                        child: Row(
                          children: [
                            Container(
                              height: 24.h,
                              width: 24.w,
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
                                color: AppColors.black,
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
                                height: 1.3,
                                color: AppColors.black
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
                  right: 24.w,
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const EditAddress()),
                      );
                    },
                    child: Container(
                      width: 40.w,
                      height: 40.h,
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(20.r),
                          topRight: Radius.circular(20.r)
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
            
            SizedBox(height: 20.h),

            Stack(
              children: [
                Container(
                  height: 258.h,
                  width: 366.w,
                  margin: EdgeInsets.symmetric(horizontal: 24.w),
                  padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 15.h),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.all(Radius.circular(20.r)),
                  ), 
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 10.h),
                      Row(
                        children: [
                          Image.asset(
                            'assets/images/home_address.png',
                            height: 30.h,
                            width: 30.w,
                            // fit: BoxFit.cover,
                          ),
                          SizedBox(width: 27.w),
                          Text('Home', style: AppTextStyles.verifyCode),
                        ],
                      ),
                      SizedBox(height: 10.h),
                      Divider(
                        color: AppColors.textLight,
                        thickness: 1,
                      ),
                      SizedBox(height: 10.h),
                      Text(
                        "Kapiiiiii",
                        style: AppTextStyles.verifyCode,
                      ),
                      SizedBox(height: 18.h),
                
                      SizedBox(
                        height: 24.h,
                        width: 240.w,
                        child: Row(
                          children: [
                            Container(
                              height: 24.h,
                              width: 24.w,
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
                                color: AppColors.black,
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
                                height: 1.3,
                                color: AppColors.black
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
                  right: 24.w,
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const EditAddress()),
                      );
                    },
                    child: Container(
                      width: 40.w,
                      height: 40.h,
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(20.r),
                          topRight: Radius.circular(20.r)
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

            SizedBox(height: 30.h),

            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const AddNewAddress()),
                );
              },
              borderRadius: BorderRadius.circular(16.r),
              child: DottedBorder(
                borderType: BorderType.RRect,
                radius: Radius.circular(15.r),
                color: AppColors.primary,
                dashPattern: [5, 5],
                child: Container(
                  height: 60.h,
                  width: 366.w,
                  alignment: Alignment.center,
                  child: Text(
                    '+ Add New Shipping Address',
                    style: AppTextStyles.help.copyWith(
                      color: AppColors.primary,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
            ),

            SizedBox(height: 40.h),

            CustomButton(
              text: "Continue",
              onTap: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const PaymentMethod()),
                );
              },
            ),
            SizedBox(height: 135.h),
          ],
        ),
      ),
    );
  }

}
