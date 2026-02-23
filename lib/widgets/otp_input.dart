import 'package:flutter/material.dart';
import '../utils/colors.dart';
import '../utils/text_styles.dart';

class OtpInput extends StatelessWidget {
  final int length;
  final List<TextEditingController> controllers;

  OtpInput({
    super.key,
    this.length = 6,
  }) : controllers =
            List.generate(length, (_) => TextEditingController());

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(length, (index) {
        return _OtpBox(
          controller: controllers[index],
          autoFocus: index == 0,
          onChanged: (value) {
            if (value.length == 1 && index < length - 1) {
              FocusScope.of(context).nextFocus();
            }
          },
        );
      }),
    );
  }
}

class _OtpBox extends StatelessWidget {
  final TextEditingController controller;
  final bool autoFocus;
  final ValueChanged<String> onChanged;

  const _OtpBox({
    required this.controller,
    required this.onChanged,
    this.autoFocus = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            offset: const Offset(0, 5),
            blurRadius: 20,
            color: Colors.black.withValues(alpha: 0.03),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        autofocus: autoFocus,
        maxLength: 1,
        keyboardType: TextInputType.number,
        textAlign: TextAlign.center,
        style: AppTextStyles.verifyCode,
        decoration: const InputDecoration(
          counterText: '',
          border: InputBorder.none,
        ),
        onChanged: onChanged,
      ),
    );
  }
}
