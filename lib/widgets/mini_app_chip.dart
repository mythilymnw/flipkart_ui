import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class MiniAppChip extends StatelessWidget {
  final String labelTitle;
  final IconData displayIcon;
  final bool isCurrentlySelected;
  final VoidCallback actionCallback;

  const MiniAppChip({
    super.key,
    required this.labelTitle,
    required this.displayIcon,
    required this.isCurrentlySelected,
    required this.actionCallback,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: actionCallback,
      child: Container(
        width: 80,
        height: 48,
        decoration: BoxDecoration(
          color: isCurrentlySelected
              ? const Color(0xFFFFE500) // Yellow background
              : Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: Colors.grey.shade300,
            width: 1,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              displayIcon,
              size: 18,
              color: AppColors.flipkartBlue,
            ),
            const SizedBox(height: 2),
            Text(
              labelTitle,
              style: TextStyle(
                fontSize: 11,
                fontWeight: isCurrentlySelected
                    ? FontWeight.bold
                    : FontWeight.w500,
                color: AppColors.textBlackPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
