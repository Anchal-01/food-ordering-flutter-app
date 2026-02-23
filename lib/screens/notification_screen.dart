import 'package:flutter/material.dart';
import '../utils/text_styles.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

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
                  left: size.width * (24 / 414),
                  top: size.height * (26 / 980),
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
                          width: size.width * (50 / 414),
                          height: size.width * (100 / 980),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.all(Radius.circular(15)),
                          ),
                          child: Center(
                            child: Image.asset(
                              'assets/icons/back_tick.png',
                              width: size.width * (8 / 50),
                              height: size.width * (16 / 100),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                  SizedBox(width: size.width * (20 / 414),),

                  Text("Notification", style: AppTextStyles.heading,)
                ],
                ),
              ),
            ),

            SizedBox(height: size.height * (26 / 980),),
            
            Padding(
              padding: const EdgeInsets.only(left: 18, right: 24, top: 16),
              child: Column(
                children: [
                  menuItem(
                    image: 'assets/images/complete_order.png',
                    title: 'Your order is completed!',
                    subtitle: '5 minutes ago',
                  ),
                  menuItem(
                    image: 'assets/images/crispy_chicken.png',
                    title: 'Dear customer your delivery arrive on 11PM',
                    subtitle: '1 hour ago',
                  ),
                  menuItem(
                    image: 'assets/images/french_fries.png',
                    title: 'Your order is completed!',
                    subtitle: '5 minutes ago',
                  ),
                  menuItem(
                    image: 'assets/images/crispy_chicken.png',
                    title: 'Dear customer your delivery arrive on 11PM',
                    subtitle: '1 hour ago',
                  ),
                ],
              ),
            ),
            
            // const SizedBox(height: 34),
          ],
        ),
      ),
    );
  }

 Widget menuItem({
  required String image,
  required String title,
  required String subtitle,
}) {
  return Container(
    height: 90,
    margin: const EdgeInsets.only(bottom: 16),
    padding: const EdgeInsets.symmetric(horizontal: 16),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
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
        // 🔴 Circular Image
        Container(
          height: 56,
          width: 56,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: const Color(0xFFD63348), width: 2),
            image: DecorationImage(
              image: AssetImage(image),
              fit: BoxFit.cover,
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
                style: AppTextStyles.notification,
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

}
