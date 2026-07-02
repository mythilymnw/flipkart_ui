import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class CustomSearchAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String activeSearchQuery;
  final bool renderBackNavigation;
  final VoidCallback? onBackTap;

  const CustomSearchAppBar({
    super.key,
    required this.activeSearchQuery,
    this.renderBackNavigation = false,
    this.onBackTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      child: SafeArea(
        bottom: false,
        child: Row(
          children: [
            if (renderBackNavigation)
              IconButton(
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
                icon: const Icon(Icons.arrow_back, color: AppColors.textBlackPrimary, size: 24),
                onPressed: onBackTap ?? () => Navigator.pop(context),
              ),
            if (renderBackNavigation) const SizedBox(width: 10),
            Expanded(
              child: Container(
                height: 42,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.grey.shade400, width: 1.2),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Row(
                  children: [
                    const Icon(Icons.search, color: AppColors.textGreySecondary, size: 20),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        activeSearchQuery,
                        style: const TextStyle(color: AppColors.textBlackPrimary, fontSize: 14.5, fontWeight: FontWeight.w400),
                      ),
                    ),
                    const Icon(Icons.camera_alt_outlined, color: AppColors.textGreySecondary, size: 22),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 12),
            const Icon(Icons.qr_code_scanner, color: AppColors.textBlackPrimary, size: 28),
          ],
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(58);
}
