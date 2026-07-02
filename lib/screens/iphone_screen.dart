import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../widgets/custom_app_bar.dart';
import '../widgets/product_search_tile.dart';

class IphoneScreen extends StatelessWidget {
  const IphoneScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> iphoneListings = [
      {
        'title': 'Apple iPhone 14 (256GB)',
        'reviews': '2,31,456',
        'discount': '9%',
        'oldPrice': '69,990',
        'price': '62,990',
        'bankOffer': '₹ 62,900 With Bank Offer',
        'image': 'assets/images/phone.jpeg',
      },
      {
        'title': 'Apple iPhone 15 (256GB)',
        'reviews': '1,21,456',
        'discount': '12%',
        'oldPrice': '79,990',
        'price': '69,990',
        'bankOffer': '₹ 68,900 With Bank Offer',
        'image': 'assets/images/samsung.jpeg',
      },
      {
        'title': 'Apple iPhone 15 (256GB)',
        'reviews': '1,21,456',
        'discount': '12%',
        'oldPrice': '79,990',
        'price': '69,990',
        'bankOffer': '₹ 68,900 With Bank Offer',
        'image': 'assets/images/samsung.jpeg',
      },
      {
        'title': 'Apple iPhone 15 (256GB)',
        'reviews': '1,21,456',
        'discount': '12%',
        'oldPrice': '79,990',
        'price': '69,990',
        'bankOffer': '₹ 68,900 With Bank Offer',
        'image': 'assets/images/samsung.jpeg',
      },
      {
        'title': 'Apple iPhone 15 (256GB)',
        'reviews': '1,21,456',
        'discount': '12%',
        'oldPrice': '79,990',
        'price': '69,990',
        'bankOffer': '₹ 68,900 With Bank Offer',
        'image': 'assets/images/samsung.jpeg',
      },
    ];

    return Scaffold(
      backgroundColor: Colors.white,

      appBar: CustomSearchAppBar(
        activeSearchQuery: 'iphone',
        renderBackNavigation: true,
        onBackTap: () => Navigator.pop(context),
      ),

      body: Column(
        children: [
          const SizedBox(height: 10),
          const Divider(
            height: 1,
            thickness: 2,
            color: AppColors.textGreySecondary,
          ),

          // Product List
          Expanded(
            child: ListView.separated(
              itemCount: iphoneListings.length,
              separatorBuilder: (_, __) => const Divider(
                height: 1,
                thickness: 1,
                color: AppColors.containerBorderGrey,
              ),
              itemBuilder: (context, index) {
                final product = iphoneListings[index];

                return ProductSearchTile(
                  itemFullName: product['title'] ?? '',
                  reviewCount: product['reviews'] ?? '0',
                  dropPercent: product['discount'] ?? '0%',
                  initialStrikePrice: product['oldPrice'] ?? '0',
                  clearPayablePrice: product['price'] ?? '0',
                  primaryBankOffer: product['bankOffer'] ?? '',
                  phoneImage: product['image'] ?? '',
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}