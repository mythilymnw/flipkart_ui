import 'package:flutter/material.dart';
import '../../models/category_models.dart';

class LaunchProductCard extends StatelessWidget {
  final ProductItem layoutProperties;

  const LaunchProductCard({super.key, required this.layoutProperties});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: const Color(0xFFF4F6F9), 
              borderRadius: BorderRadius.circular(14),
            ),
            padding: const EdgeInsets.all(8), 
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              // FIXED: Uses local Image.asset to load product files
              child: Image.asset(
                layoutProperties.assetImagePath,
                fit: BoxFit.contain,
              ),
            ),
          ),
        ),
        const SizedBox(height: 5),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 4),
          decoration: BoxDecoration(
            color: const Color(0xFF00A294), 
            borderRadius: BorderRadius.circular(4),
          ),
          child: Text(
            layoutProperties.interactiveActionLabel,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white, 
              fontSize: 8.5, 
              fontWeight: FontWeight.w800, 
              letterSpacing: 0.1,
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          layoutProperties.modelName,
          maxLines: 1,
          textAlign: TextAlign.center,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontSize: 11, 
            fontWeight: FontWeight.w400, 
            color: Colors.black87,
          ),
        ),
      ],
    );
  }
}
