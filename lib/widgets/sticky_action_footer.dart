import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class StickyActionFooter extends StatelessWidget {
  final String calculatedEmiString;
  final VoidCallback executionCallback;

  const StickyActionFooter({super.key, required this.calculatedEmiString, required this.executionCallback});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 4, offset: const Offset(0, -2))], // Fixed precision deprecation
      ),
      child: Row(
        children: [
          Container(
            width: 60,
            height: double.infinity,
            decoration: const BoxDecoration(border: Border(right: BorderSide(color: AppColors.containerBorderGrey))),
            child: IconButton(icon: const Icon(Icons.add_shopping_cart_outlined, color: AppColors.textBlackPrimary), onPressed: () {}),
          ),
          Expanded(
            child: Container(
              color: Colors.white,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Pay With EMI', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.textBlackPrimary)),
                  Text('From ₹$calculatedEmiString/ m', style: const TextStyle(fontSize: 10, color: AppColors.textGreySecondary)),
                ],
              ),
            ),
          ),
          Expanded(
            child: InkWell(
              onTap: executionCallback,
              child: Container(
                color: AppColors.buyNowAmber,
                child: const Center(
                  child: Text('Buy now', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.textBlackPrimary)),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
