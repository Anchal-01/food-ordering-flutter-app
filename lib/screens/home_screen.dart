import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../utils/colors.dart';
import '../utils/text_styles.dart';
// import '../widgets/boxed_nav_icon.dart';
import '../widgets/home_drawer.dart';
import 'notification_screen.dart';
import 'item_details.dart';
import 'cart_product.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // int _currentIndex = 0;
  

  @override
  Widget build(BuildContext context) {
    // final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F2),
      endDrawer: const HomeDrawer(),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ===== CUSTOM HEADER =====
            SafeArea(
              bottom: false,
              child: Padding(
                padding: EdgeInsets.only(
                  top: 26.h,
                  left: 24.w,
                  right: 24.w,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(height: 10.h,),
                    Image.asset(
                      'assets/images/Logo-ufficiale-Ambu-1.png',
                      height: 30.h,
                      width: 101.w,
                    ),

                    SizedBox(width: 180.w),

                    GestureDetector(
                      onTap: () {
                         Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder:(_) => const NotificationScreen(),
                        ),
                      );
                      },
                      child: Container(
                        width: 19.w,
                        height: 22.h,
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
                                width: 18.w,
                                height: 22.h,
                              ),
                            ),

                            // 🔴 Notification Dot
                            Positioned(
                              left: 11.w,
                              child: Container(
                                width: 8.w,
                                height: 8.h,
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

                    SizedBox(width: 16.w),

                    Builder(
                      builder: (context) {
                        return GestureDetector(
                          onTap: () {
                            Scaffold.of(context).openEndDrawer();
                          },
                          child: Container(
                            width: 50.w,
                            height: 50.h,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20.r),
                            ),
                            child: Center(
                              child: Image.asset(
                                'assets/icons/menuicon.png',
                                // width: 20.w,
                                // height: 105.h,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),

            // ===== HERO BANNER =====
            Padding(
              padding: EdgeInsets.only(
                left: 24.w,
                right: 24.w,
                top: 26.h,
              ),
              child: Stack(
                children: [
                  Container(
                    height: 160.h,
                    width: 366.w,
                    decoration: BoxDecoration(
                      color: AppColors.picback,
                      borderRadius: BorderRadius.circular(15.r),
                      image: const DecorationImage(
                        image: AssetImage(
                          'assets/images/burger_banner.png',
                          ),
                        fit: BoxFit.cover,
                      ),
                    ),  
                  ),
                  Positioned(
                    left: 12.w,
                    top: 38.h,
                    child: RichText(
                      textAlign: TextAlign.start,
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: "Make the",
                            style: AppTextStyles.heading.copyWith(
                              color: AppColors.white,
                              // height: 1.2,
                            ),
                          ),
                          TextSpan(
                            text: "\namburger",
                            style: AppTextStyles.heading.copyWith(
                              color: AppColors.primary, 
                              height: 1.2,
                            ),
                          ),
                          TextSpan(
                            text: "\ngreat again",
                            style: AppTextStyles.heading.copyWith(
                              color: AppColors.white,
                              height: 1.2,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // ===== BEST SELLER =====
            _sectionHeader("Best Seller"),

            SizedBox(
              height: 409.h,
              width: 480.w,
              child: ListView.builder(
                padding: const EdgeInsets.only(left: 24),
                scrollDirection: Axis.horizontal,
                itemCount: 3,
                itemBuilder: (context, index) {
                  return _bestSellerCard();
                },
              ),
            ),

            // ===== MENU =====
            _sectionHeader("Menu"),
            
            Padding(
              padding: const EdgeInsets.only(left: 24, right: 24, top: 16),
              child: Column(
                children: [
                  menuItem(
                    image: 'assets/images/french_fries.png',
                    title: 'French Fries',
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => const ItemDetails()));
                    }
                  ),
                  menuItem(
                    image: 'assets/images/crispy_chicken.png',
                    title: 'Crispy Chicken',
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => const ItemDetails()));
                    }
                  ),
                  menuItem(
                    image: 'assets/images/original_burger.png',
                    title: 'The Original Burger',
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => const ItemDetails()));
                    }
                  ),
                ],
              ),
            ),


            const SizedBox(height: 30),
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

  // ===== SECTION HEADER =====
  Widget _sectionHeader(String title) {
    // final size = MediaQuery.of(context).size;
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 25, 18, 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: AppTextStyles.heading.copyWith(fontSize: 18)),
          Text(
            "See All",
            style: AppTextStyles.hint.copyWith(color: AppColors.primary),
          ),
        ],
      ),
    );
  }

  // ===== BEST SELLER CARD =====
  Widget _bestSellerCard() {
    return Container(
      width: 230.w,
      height: 369.h,
      margin: const EdgeInsets.only(right: 18),
      padding: const EdgeInsets.only(top: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            offset: const Offset(0, 10),
            blurRadius: 40,
            spreadRadius: 0, 
            color: Colors.black.withValues(alpha: 0.03),
          ),
        ],
      ),
      child: Column(
        children: [
          Image.asset(
            'assets/images/chicken_burger.png',
             height: 152.h,
             width: 210.w,
          ),
          SizedBox(height: 24.h),
          Text("Chicken Burger", style: AppTextStyles.labelText, textAlign: TextAlign.center,),
          SizedBox(height: 15.h),
          SizedBox(
            // width: 173.w,
            child: Text(
              "Pollo Fritto 100g, insalata, mayo",
              textAlign: TextAlign.center,
              style: AppTextStyles.subText.copyWith(
                height: 1.2,
              ),
            ),
          ),
          SizedBox(height: 18.h),
          Text("\$6.50", style: AppTextStyles.heading.copyWith(color: AppColors.primary)),
          SizedBox(height: 18.h),
          ElevatedButton(
            onPressed: () {
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const CartProduct()));
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.textSecondary, // Figma dark blue
              elevation: 0, // remove default shadow
              minimumSize: Size(160.w, 40.h), // width & height
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(40.r), // pill shape
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16),
            ),
            child: Text(
              "Add to cart",
              style: AppTextStyles.button.copyWith(
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ===== MENU ITEM =====
 Widget menuItem({
  required String image,
  required String title,
  required VoidCallback? onTap,
}) {
  return InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(16.r),
    child: Container(
      height: 90.h,
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(16.r),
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
            height: 56.h,
            width: 56.w,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.primary, width: 2.w),
              image: DecorationImage(
                image: AssetImage(image),
                fit: BoxFit.cover,
              ),
            ),
          ),

          SizedBox(width: 14.w),

          Expanded(
            child: Text(
              title,
              style: AppTextStyles.labelText.copyWith(
                color: AppColors.black,
                fontSize: 14,
                height: 14 / 16,
              ),
            ),
          ),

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
