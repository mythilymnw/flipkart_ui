import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../widgets/custom_app_bar.dart';
import '../widgets/product_search_tile.dart';

class SamsungScreen extends StatelessWidget {
  const SamsungScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> samsungListings = [
      {
        'title': 'Samsung Galaxy S24 Ultra 5G (256GB)',
        'reviews': '94,321',
        'discount': '38%',
        'oldPrice': '1,34,999',
        'price': '82,987',
        'bankOffer': '₹ 82,900 With Bank Offer',
        'image': 'assets/images/phone.jpeg',
      },
      {
        'title': 'Samsung Galaxy S22 Ultra 5G (256GB)',
        'reviews': '45,120',
        'discount': '24%',
        'oldPrice': '1,12,990',
        'price': '84,990',
        'bankOffer': 'No Cost EMI from ₹3,450/mo',
        'image': 'assets/images/samsung.jpeg',
      },
      {
        'title': 'Samsung Galaxy S23 5G (128GB)',
        'reviews': '32,109',
        'discount': '15%',
        'oldPrice': '74,999',
        'price': '63,749',
        'bankOffer': '₹ 61,000 With Bank Offer',
        'image': 'assets/images/phone.jpeg',
      },
      {
        'title': 'Samsung Galaxy S23 5G (128GB)',
        'reviews': '32,109',
        'discount': '15%',
        'oldPrice': '74,999',
        'price': '63,749',
        'bankOffer': '₹ 61,000 With Bank Offer',
        'image': 'assets/images/phone.jpeg',
      },
      {
        'title': 'Samsung Galaxy S23 5G (128GB)',
        'reviews': '32,109',
        'discount': '15%',
        'oldPrice': '74,999',
        'price': '63,749',
        'bankOffer': '₹ 61,000 With Bank Offer',
        'image': 'assets/images/phone.jpeg',
      },
      {
        'title': 'Samsung Galaxy S23 5G (128GB)',
        'reviews': '32,109',
        'discount': '15%',
        'oldPrice': '74,999',
        'price': '63,749',
        'bankOffer': '₹ 61,000 With Bank Offer',
        'image': 'assets/images/samsung.jpeg',
      },
    ];

    return Scaffold(
      backgroundColor: Colors.white,

      appBar: CustomSearchAppBar(
        activeSearchQuery: 'samsung',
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


          Expanded(
            child: ListView.separated(
              itemCount: samsungListings.length,
              separatorBuilder: (_, __) => const Divider(
                height: 1,
                thickness: 1,
                color: AppColors.containerBorderGrey,
              ),
              itemBuilder: (context, index) {
                final product = samsungListings[index];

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
