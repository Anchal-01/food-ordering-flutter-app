import 'package:abmu_app/screens/verification_screen.dart';
import 'package:flutter/material.dart';
import '../utils/colors.dart';
import '../widgets/custom_textfield.dart';
import '../widgets/custom_button.dart';

class MyOrder extends StatelessWidget {
  const MyOrder({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        child: Column(
          children: [
            SafeArea(
              bottom: false,
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: size.width * (12 / 414),
                  // vertical: size.height * (16 / 1291),
                ),
                child: Row(
                  children: [
                    SizedBox(width: size.width * (24 / 414)),
                    Image.asset(
                      'assets/images/Logo-ufficiale-Ambu-1.png',
                      height: size.height * (116 / 1291),
                      width: size.width * (101 / 414),
                      // fit: BoxFit.contain,
                    ),

                    SizedBox(width: size.width * (180 / 414)),

                    GestureDetector(
                      onTap: () {},
                      child: Container(
                        width: size.width * (19 / 414),
                        height: size.height * (112 / 1291),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(1),
                        ),
                        child: Stack(
                          children: [
                            // Bell Icon
                            Center(
                              child: Image.asset(
                                'assets/icons/Vector.png',
                                width: size.width * (18 / 414),
                                height: size.height * (112 / 1291),
                              ),
                            ),

                            // 🔴 Notification Dot
                            Positioned(
                              left: size.width * (11 / 414),
                              child: Container(
                                width: size.width * (8 / 414),
                                height: size.height * (100 / 1291),
                                decoration: const BoxDecoration(
                                  color: Color(0xFFD63348),
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: size.height * (50 / 896)),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: [
                  const CustomTextField(
                    label: "Email Address",
                    hint: "Enter email address",
                  ),

                  SizedBox(height: size.height * (40 / 896)),

                  CustomButton(
                    text: "Send",
                    onTap: () {
                      Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder:(_) => const VerificationScreen(),
                            ),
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
