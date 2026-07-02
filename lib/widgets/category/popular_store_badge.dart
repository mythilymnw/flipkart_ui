import 'package:flutter/material.dart';
import '../../models/category_models.dart';

class PopularStoreBadge extends StatelessWidget {
  final StoreItem presentationConfig;

  const PopularStoreBadge({super.key, required this.presentationConfig});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: 76,
          height: 76,
          decoration: BoxDecoration(
            color: const Color(0xFFF4F6F9),
            borderRadius: BorderRadius.circular(16),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            
            child: Image.asset(
              presentationConfig.assetImagePath,
              fit: BoxFit.cover,
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          presentationConfig.storeTitle,
          textAlign: TextAlign.center,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontSize: 10.5,
            fontWeight: FontWeight.w500,
            color: Colors.black87,
            height: 1.2,
          ),
        ),
      ],
    );
  }
}
