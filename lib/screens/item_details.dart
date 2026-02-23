import 'package:abmu_app/screens/cart_product.dart';
import 'package:abmu_app/utils/colors.dart';
import 'package:abmu_app/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../utils/text_styles.dart';
import '../widgets/modify_product.dart';

enum ItemSize { small, large } 
enum ModifyIngredient { first, second, third }

class ItemDetails extends StatefulWidget {
  const ItemDetails({super.key});

  @override
  State<ItemDetails> createState() => _ItemDetailsState();
}

class _ItemDetailsState extends State<ItemDetails> {
  ItemSize _selectedSize = ItemSize.small;
  ModifyIngredient _selectedModifyIngredient = ModifyIngredient.first;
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
                    Text("Cheese Burger", style: AppTextStyles.heading,)
                  ],
                ),
              ),
            ),

            SizedBox(height: 26.h),

            Column(
              children: [
                Container(
                  width: 346.w,
                  height: 840.h,
                  margin: EdgeInsets.symmetric(horizontal: 34.w),
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  decoration: BoxDecoration(
                    color: AppColors.cardBackground,
                    borderRadius: BorderRadius.all(Radius.circular(20.r)),
                  ),
                  child: Column(
                    children: [
                      Stack(
                        children: [
                          Container(
                            width: 306.w,
                            height: 236.h,
                            margin: EdgeInsets.only(top: 20.h),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15.r),
                              image: DecorationImage(
                                image: AssetImage('assets/images/chicken_burger.png'),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          Positioned(
                            top: 30.h,
                            right: 10.w,
                            child: GestureDetector(
                              onTap: () => Navigator.pop(context),
                              child: Container(
                                width: 30.w,
                                height: 30.h,
                                decoration: BoxDecoration(
                                  color: AppColors.cardBackground,
                                  shape: BoxShape.circle
                                ),
                                alignment: Alignment.center,
                                child: Image.asset(
                                  'assets/icons/heart.png',
                                  color: AppColors.primary,
                                  height: 15.h,
                                  width: 15.w,
                                ),
                              ),
                            ),
                          )
                        ],
                      ),

                      SizedBox(height: 30.h),

                      Text('Crispy Chicken', style: AppTextStyles.heading.copyWith(color: AppColors.textSecondary),),
                      SizedBox(height: 22.h),
                      Text('''Pollo Fritto 100g, insalata, mayo''', style: AppTextStyles.subText.copyWith(fontSize: 16, letterSpacing: 0.0)),
                      SizedBox(height: 40.h),

                      Container(
                        height: 72.h,
                        width: 290.w,
                        margin: EdgeInsets.symmetric(horizontal: 8.w),
                        // padding: EdgeInsets.only(bottom: 20.h),
                        // color: AppColors.textLight,
                        child: Column(
                          children: [
                            buildSizeOption(
                              title: "Small 5 pz.",
                              price: "4,90",
                              value: ItemSize.small,
                            ),
                             buildSizeOption(
                              title: "Large 10 pz.",
                              price: "8,90",
                              value: ItemSize.large,
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 19.h),

                      Container(
                        height: 214.h,
                        width: 306.w,
                        padding: EdgeInsets.symmetric(horizontal: 20.w),
                        decoration: BoxDecoration(
                          color: AppColors.background,
                          borderRadius: BorderRadius.circular(15.r)
                        ),
                        child: Column(
                          children: [
                            SizedBox(height: 40.h),
                            Text('Modify Ingredients', style: AppTextStyles.labelText.copyWith(fontSize: 18)),
                            SizedBox(height: 20.h),
                            
                            ModifyProduct<ModifyIngredient>(
                              title: "Pomosoro",
                              price: "1,90",
                              value: ModifyIngredient.first,
                              groupValue: _selectedModifyIngredient,
                              onChanged: (value) {
                                setState(() {
                                  _selectedModifyIngredient = value;
                                });
                              },
                            ),
                            SizedBox(height: 8.h),
                            ModifyProduct<ModifyIngredient>(
                              title: "Insalate",
                              price: "1,90",
                              value: ModifyIngredient.second,
                              groupValue: _selectedModifyIngredient,
                              onChanged: (value) {
                                setState(() {
                                  _selectedModifyIngredient = value;
                                });
                              },
                            ),
                            SizedBox(height: 8.h),
                            ModifyProduct<ModifyIngredient>(
                              title: "ETC",
                              price: "1,90",
                              value: ModifyIngredient.third,
                              groupValue: _selectedModifyIngredient,
                              onChanged: (value) {
                                setState(() {
                                  _selectedModifyIngredient = value;
                                });
                              },
                            ),
                            SizedBox(height: 40.h),
                          ],
                        ),

                      ),

                      SizedBox(height: 37.h),

                      CustomButton(text: "Add to cart",
                       onTap: () {
                        Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const CartProduct()));
                       }
                      ),

                      SizedBox(height: 30.h)
                    ],
                  ),
                ),
              ],
            ),

            SizedBox(height: 100.h)
          ],
        ),
      ),
    );
  }

// radio button for size selection
  Widget buildSizeOption({
    required String title,
    required String price,
    required ItemSize value,
  }) {
    final bool isSelected = _selectedSize == value;
    
    return InkWell(
      onTap: () {
        setState(() {
          _selectedSize = value;
        });
      },
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: 16.w,
                height: 16.h,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.red, 
                    width: 1,
                  ),
                ),
                child: isSelected
                ? Center(
                  child: Container(
                    width: 8.w,
                    height: 8.h,
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                  ),
                )
                : null,
              ),

              SizedBox(width: 7.w),
              Text(
                title,
                style: AppTextStyles.help.copyWith(color: AppColors.black)
              ),
            ],
          ),
          
          Text(
            price,
            style: AppTextStyles.activeTab,
          ),
        ],
      ),
    );
  }
}