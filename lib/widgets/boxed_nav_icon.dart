import 'package:flutter/material.dart';

class BoxedNavIcon extends StatelessWidget {
  final String assetPath;
  final bool isSelected;

  const BoxedNavIcon({
    super.key,
    required this.assetPath,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      // color: Colors.white,
      decoration: BoxDecoration(
        color: isSelected ? Colors.blue.withValues(alpha: 0.1) : Colors.transparent,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Image.asset(
        assetPath,
        height: 22,
        width: 22,
      ),
    );
  }
}
