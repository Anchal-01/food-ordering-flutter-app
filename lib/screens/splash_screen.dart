import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'login_screen.dart';
import '../utils/colors.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 5), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Stack(
        children: [
          Positioned(
            top: 20.h,
            left: 255.w,
            child: Image.asset(
              'assets/images/ambu2.png',
              width: 130.w,
              height: 159.h,
            ),
          ),
          Positioned(
            top: 409.h,
            left: 77.w,
            child: Image.asset(
              'assets/images/ambu_logo.png',
              width: 260.w,
              height: 78.h,
            ),
          ),
          Positioned(
            top: 724.h,
            child: Image.asset(
              'assets/images/ambu1.png',
              width: 160.w,
              height: 172.h,
            ),
          ),
        ]
      )
    );
  }
}
