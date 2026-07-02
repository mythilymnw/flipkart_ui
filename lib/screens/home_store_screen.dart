import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../widgets/category_grid_card.dart';
import '../widgets/custom_app_bar.dart';
import '../widgets/mini_app_chip.dart';
import '../widgets/sale_promo_card.dart';
import '../widgets/address_coin_chip.dart';

import 'grocery_hub_screen.dart';
import 'iphone_screen.dart';
import 'samsung_screen.dart';
class HomeStoreScreen extends StatelessWidget {
  const HomeStoreScreen({super.key});

  Widget _buildImageCardItem(String nameLabel, String networkImageUrl) {
    return Container(
      width: 95,
      margin: const EdgeInsets.only(right: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Image.network(
                networkImageUrl,
                fit: BoxFit.contain,
                errorBuilder: (_, __, ___) =>
                    const Icon(Icons.laptop_chromebook, color: Colors.grey),
              ),
            ),
          ),
          const Divider(height: 1, thickness: 0.5),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 6.0),
            child: Text(
              nameLabel,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w500,
                color: AppColors.textBlackPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> techPromoItems = [
      {
        'title': 'Samsang S22',
        'subTitle': 'Sale is live',
        'image': 'assets/images/samsung.jpeg',
      },
      {
        'title': 'Apple laptops',
        'subTitle': '',
        'image': 'assets/images/laptop.jpeg',
      },
      {
        'title': 'Lenovo Laptops',
        'subTitle': '',
        'image': 'assets/images/laptop.jpeg',
      },
    ];

    final List<Map<String, String>> shoesPromoItems = [
      {
        'title': 'adidas shoes',
        'subTitle': '',
        'image': 'assets/images/shoes.webp',
      },
      {
        'title': 'Nike Shoes',
        'subTitle': '',
        'image': 'assets/images/shoes.webp',
      },
      {
        'title': 'Puma shoes',
        'subTitle': '',
        'image': 'assets/images/shoes.webp',
      },
    ];

    return Scaffold(
      backgroundColor: AppColors.backgroundLightGrey,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: AppColors.homeSkyGradient,
            stops: [0.18, 0.18],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12.0,
                  vertical: 8.0,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    MiniAppChip(
                      labelTitle: 'Flipkart',
                      displayIcon: Icons.flash_on,
                      isCurrentlySelected: true,
                      actionCallback: () {},
                    ),
                    MiniAppChip(
                      labelTitle: 'Pay',
                      displayIcon: Icons.account_balance_wallet,
                      isCurrentlySelected: false,
                      actionCallback: () {},
                    ),
                    MiniAppChip(
                      labelTitle: 'Travel',
                      displayIcon: Icons.flight,
                      isCurrentlySelected: false,
                      actionCallback: () {},
                    ),
                    MiniAppChip(
                      labelTitle: 'Grocery',
                      displayIcon: Icons.shopping_basket,
                      isCurrentlySelected: false,
                      actionCallback: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const GroceryHubScreen(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),

              const AddressCoinStrip(),
              const CustomSearchAppBar(activeSearchQuery: 'Mobiles'),

              Expanded(
                child: ListView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12.0,
                    vertical: 8.0,
                  ),
                  children: [
                    // Main Slider Promo Banner
                    Container(
                      height: 165,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        image: const DecorationImage(
                    image: AssetImage('assets/images/bigbasket.jpeg'),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),

                    const SizedBox(height: 6),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(
                        5,
                        (index) => Container(
                          width: index == 0 ? 16 : 6,
                          height: 6,
                          margin: const EdgeInsets.symmetric(horizontal: 2.5),
                          decoration: BoxDecoration(
                            color: index == 0
                                ? Colors.grey.shade600
                                : Colors.grey.shade300,
                            borderRadius: BorderRadius.circular(3),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Central Categories
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8.0,
                        vertical: 12.0,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: GridView.count(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        crossAxisCount: 4,
                        mainAxisSpacing: 16,
                        crossAxisSpacing: 8,
                        childAspectRatio: 0.85,
                        children: [
                          GestureDetector(
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const GroceryHubScreen(),
                              ),
                            ),
                            child: const CategoryGridCard(
                              matrixTitle: 'Grocery',
                              image: AssetImage('assets/images/grocery.jpeg'),
                            ),
                          ),
                          const CategoryGridCard(
                            matrixTitle: 'Beauty',
                            image: AssetImage('assets/images/beauty.jpeg'),
                          ),
                          const CategoryGridCard(
                            matrixTitle: 'Fashion',
                            image: AssetImage('assets/images/fashion.jpeg'),
                          ),
                          const CategoryGridCard(
                            matrixTitle: 'Sony Tv',
                            image: AssetImage('assets/images/sony.jpeg'),
                          ),

                          GestureDetector(
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const IphoneScreen(),
                              ),
                            ),
                            child: const CategoryGridCard(
                              matrixTitle: 'Mobiles',
                              image: AssetImage('assets/images/phone.jpeg'),
                            ),
                          ),
                          GestureDetector(
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const SamsungScreen(),
                              ),
                            ),
                            child: const CategoryGridCard(
                              matrixTitle: 'Samsang',
                              image: AssetImage('assets/images/samsung.jpeg'),
                            ),
                          ),
                          const CategoryGridCard(
                            matrixTitle: 'Furniture',
                            image: AssetImage('assets/images/furniture.jpeg'),
                          ),
                          const CategoryGridCard(
                            matrixTitle: 'Idols',
                            image: AssetImage('assets/images/idols.jpeg'),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),

                    const Text(
                      'Rahul, is still looking for these..',
                      style: TextStyle(
                        fontSize: 14.5,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textBlackPrimary,
                      ),
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      height: 115,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: [
                          _buildImageCardItem('Laptops', 'assets/images/laptop.jpeg'),
                          _buildImageCardItem('Sunscreen', 'assets/images/sunscreen.jpeg'),
                          _buildImageCardItem('Mobile Case', 'assets/images/mobilecase.jpeg'),
                          _buildImageCardItem('Bulb', 'assets/images/bulb.jpeg'),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    FKSalePromoCard(
                      cardHeading: 'Shop Before the Sale',
                      promoItemsList: techPromoItems,
                    ),
                    Container(
                      height: 155,
                      margin: const EdgeInsets.symmetric(vertical: 8.0),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        image: const DecorationImage(
                          image: AssetImage('assets/images/grocery.jpeg'),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    FKSalePromoCard(
                      cardHeading: 'Shop Before the Sale',
                      promoItemsList: shoesPromoItems,
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Top Grocery Sale',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textBlackPrimary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      height: 165,
                      margin: const EdgeInsets.only(bottom: 24.0),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        image: const DecorationImage(
                          image: AssetImage('assets/images/phone.jpeg'),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
