import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppStyles {
  static const TextStyle productHeaderTitle = TextStyle(
    fontSize: 13.0,
    color: AppColors.textBlackPrimary,
    fontWeight: FontWeight.w400,
    height: 1.3,
  );

  static const TextStyle currencyBigDisplay = TextStyle(
    fontSize: 22.0,
    fontWeight: FontWeight.bold,
    color: AppColors.textBlackPrimary,
  );

  static final BoxDecoration productTileShadow = BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(4.0),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withValues(alpha: 0.04),
        blurRadius: 4,
        offset: const Offset(0, 2),
      ),
    ],
  );
}
