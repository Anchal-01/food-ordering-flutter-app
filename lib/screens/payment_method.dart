import 'package:abmu_app/screens/home_screen.dart';
import 'package:abmu_app/utils/colors.dart';
import 'package:flutter/material.dart';
import '../utils/text_styles.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PaymentMethod extends StatefulWidget {
  const PaymentMethod({super.key});

  @override
  State<PaymentMethod> createState() => _PaymentMethodState();
}

class _PaymentMethodState extends State<PaymentMethod> {
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F2),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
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

                  Text("Payment Method", style: AppTextStyles.heading,)
                ],
                ),
              ),
            ),

            SizedBox(height: 26.h),
            
            Padding(
              padding: EdgeInsets.only(left: 24.w, right: 24.w),
              child: Column(
                children: [
                  menuItem(
                    image: 'assets/images/cod.png',
                    title: 'Case on Delivery',
                    // subtitle: '5 minutes ago',
                  ),
                  menuItem(
                    image: 'assets/images/pod.png',
                    title: 'Pos on Delivery',
                    // subtitle: '1 hour ago',
                  ),
                  menuItem(
                    image: 'assets/images/paypal.png',
                    title: 'PayPal',
                    subtitle: '5 minutes ago',
                  ),
                  menuItem(
                    image: 'assets/images/visa.png',
                    title: 'Visa Card',
                    subtitle: '1 hour ago',
                  ),
                ],
              ),
            ),
            
            SizedBox(height: 30.h),
            Center(
              child: Text(
                "Or",
                style: AppTextStyles.labelText,
                textAlign: TextAlign.center,
              ),
            ),

            SizedBox(height: 30.h),

            Row(
              children: [
                Container(
                  height: 80.h,
                  width: 173.w,
                  padding: EdgeInsets.symmetric(horizontal: 25.w),
                  margin: EdgeInsets.only(left: 24.w),
                  decoration: BoxDecoration(
                    color: AppColors.cardBackground,
                    borderRadius: BorderRadius.circular(15.r)
                  ),
                  child: Image.asset(
                    'assets/images/gpay.png',
                    height: 34.h,
                    width: 80.w,
                  ),
                ),

                SizedBox(width: 20.w),
                Container(
                  height: 80.h,
                  width: 173.w,
                  padding: EdgeInsets.symmetric(horizontal: 25.w),
                  margin: EdgeInsets.only(right: 24.w),
                  decoration: BoxDecoration(
                    color: AppColors.cardBackground,
                    borderRadius: BorderRadius.circular(15.r)
                  ),
                  child: Image.asset(
                    'assets/images/applepay.png',
                    height: 34.h,
                    width: 80.w,
                  ),
                ),            
              ],
            ),

            SizedBox(height: 40.h),
            Center(
              child: SizedBox(
                width: 310.w,
                height: 60.h,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(40),
                    ),
                  ),
                  onPressed: () {
                     _showPaymentPopup(context);
                  },
                  child: Text(
                    "Proceed to Payment",
                    style: AppTextStyles.labelText.copyWith(color: AppColors.white),
                    textAlign: TextAlign.center,
                  ),
                ),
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
  String subtitle = '',
}) {
  return Container(
    height: 100.h,
    margin: EdgeInsets.only(bottom: 16.h),
    padding: EdgeInsets.symmetric(horizontal: 16.w),
    // padding: EdgeInsets.only(left: 16.w, right: 16.w, top: 5.h),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(15),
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
          height: 60.h,
          width: 60.w,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8.r),
            color: AppColors.paymentback,
            // border: Border.all(color: const Color(0xFFD63348), width: 2),
            image: DecorationImage(
              image: AssetImage(image),
              fit: BoxFit.contain,
            ),
          ),
        ),

        const SizedBox(width: 14),

        // Text
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                title,
                style: AppTextStyles.labelText,
              ),
              Text(
                subtitle,
                style: AppTextStyles.subText,
              ),
            ],
          ), 
        ),
      ],
    ),
  );
}

void _showPaymentPopup(BuildContext context) {
  showDialog(
    context: context,
    // barrierDismissible: false, 
    builder: (context) {
      return Dialog(
        // shape: RoundedRectangleBorder(
        //   borderRadius: BorderRadius.circular(20.r),
        // ),
        child: Container(
          width: 320.w,
          height: 489.h,
          padding: EdgeInsets.all(24.w),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20.r)
          ),
          child: Column(
            // mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(
                'assets/images/success_order.png',
                width: 112.w,
                height: 112.h,
                fit: BoxFit.contain,
                color: AppColors.primary,
              ),

              SizedBox(height: 25.h),

              Text(
                "Your order is confirmed!",
                style: AppTextStyles.heading.copyWith(color: AppColors.textSecondary),
                textAlign: TextAlign.center,
              ),

              SizedBox(height: 15.h),

              Text(
                '''You can track the delivery in the “Orders” section ''',
                style: AppTextStyles.subText,
                textAlign: TextAlign.center,
              ),

              SizedBox(height: 25.h),

              Center(
              child: SizedBox(
                width: 310.w,
                height: 60.h,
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
                    "Continue Shopping",
                    style: AppTextStyles.labelText.copyWith(color: AppColors.white),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ),

              SizedBox(height: 16.h),

              TextButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => const HomeScreen()),
                  );
                },
                child: Text(
                  "Back to home",
                  style: AppTextStyles.notification.copyWith(fontSize: 16),
                  ),
              ),
            ],
          ),
        ),
      );
    },
  );
}

}
