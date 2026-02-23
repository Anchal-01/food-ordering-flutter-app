import 'package:abmu_app/screens/shipping_billing.dart';
import 'package:abmu_app/utils/text_styles.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/material.dart';
import '../utils/colors.dart';
import '../widgets/custom_textfield.dart';
import '../widgets/custom_button.dart';

class EditAddress extends StatefulWidget {
  const EditAddress({super.key});

  @override
  State<EditAddress> createState() => _EditAddressState();
}

class _EditAddressState extends State<EditAddress> {
  @override
  Widget build(BuildContext context) {
    // final size = MediaQuery.of(context).size;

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

                    Text("Edit Address", style: AppTextStyles.heading,)
                  ],
                ),
              ),
            ),

            SizedBox(height: 56.h),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Column(
                children: [
                  const CustomTextField(
                    label: "Full Name",
                    hint: "Kapiii",
                  ),

                  SizedBox(height: 30.h),

                  const CustomTextField(
                    label: "Mobile Number",
                    hint: "+234 803 123 4567",
                  ),

                  SizedBox(height: 30.h),

                  const CustomTextField(
                    label: "Address Type",
                    hint: "Home",
                  ),

                  SizedBox(height: 30.h),

                  const CustomTextField(
                    label: "Address",
                    hint: "Test street",
                  ),


                  SizedBox(height: 40.h),

                  CustomButton(
                    text: "Save",
                    onTap: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => const ShippingBilling()),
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
}
