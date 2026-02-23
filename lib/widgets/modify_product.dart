import 'package:abmu_app/utils/colors.dart';
import 'package:abmu_app/utils/text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ModifyProduct<T> extends StatelessWidget {
  final String title;
  final String price;
  final T value;
  final T groupValue;
  final Function(T) onChanged;

  const ModifyProduct({
    super.key,
    required this.title,
    required this.price,
    required this.value,
    required this.groupValue,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final bool isSelected = value == groupValue;

    return InkWell(
      onTap: () => onChanged(value),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: 16.w,
                height: 16.h,
                decoration: BoxDecoration(
                  // shape: BoxShape.circle,
                  border: Border.all(
                    color: AppColors.primary, 
                    width: 1.5,
                  ),
                ),
                child: isSelected
                    ? Center(
                        child: Container(
                          width: 8.w,
                          height: 8.h,
                          decoration: const BoxDecoration(
                            color: AppColors.primary,
                            shape: BoxShape.circle,
                          ),
                        ),
                      )
                    : null,
              ),
              SizedBox(width: 10.w),
              Text(
                title,
                style: AppTextStyles.verifyCode.copyWith(fontSize: 16),
              ),
            ],
          ),

          /// PRICE
          Text(
            price,
            style: AppTextStyles.activeTab,
          ),
        ],
      ),
    );
  }
}