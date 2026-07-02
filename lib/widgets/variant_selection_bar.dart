import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class VariantSelectionBar extends StatelessWidget {
  final String varianceLabel;
  final String countString;

  const VariantSelectionBar({super.key, required this.varianceLabel, required this.countString});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(border: Border(top: BorderSide(color: AppColors.containerBorderGrey))),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(varianceLabel, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: AppColors.textBlackPrimary)),
          Text(countString, style: const TextStyle(fontSize: 12, color: AppColors.textGreySecondary)),
        ],
      ),
    );
  }
}
