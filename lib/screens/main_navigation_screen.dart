import 'package:abmu_app/screens/cart_product.dart';
import 'package:abmu_app/screens/my_order.dart';
import 'package:abmu_app/screens/notification_screen.dart';
import 'package:flutter/material.dart';
import '../utils/colors.dart';
import '../widgets/boxed_nav_icon.dart';
import 'home_screen.dart';
// import 'notification_screen.dart';
// import 'cart_product.dart';
// import 'my_order.dart';
import 'profile_screen.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() =>
      _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const HomeScreen(),
    const NotificationScreen(),
    const CartProduct(),
    const MyOrder(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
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