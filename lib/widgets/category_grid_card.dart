import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class CategoryGridCard extends StatelessWidget {
  final String matrixTitle;
  final ImageProvider image;

  const CategoryGridCard({
    super.key,
    required this.matrixTitle,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 64,
          height: 64,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: Colors.white,
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image(
              image: image,
              fit: BoxFit.cover,
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          matrixTitle,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w500,
            color: AppColors.textBlackPrimary,
          ),
        ),
      ],
    );
  }
}
