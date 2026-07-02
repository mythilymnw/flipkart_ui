import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../widgets/category_grid_card.dart';
import '../widgets/address_coin_chip.dart';
import '../widgets/custom_app_bar.dart';
import '../widgets/mini_app_chip.dart';
import '../widgets/sale_promo_card.dart';

class GroceryHubScreen extends StatelessWidget {
  const GroceryHubScreen({super.key});

  Widget _buildImageCardItem(String title, String imagePath) {
    return Container(
      width: 95,
      margin: const EdgeInsets.only(right: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Image.asset(
                imagePath,
                fit: BoxFit.contain,
              ),
            ),
          ),
          const Divider(height: 1),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> groceryPromoItems = [
      {
        'title': 'Aashirvaad Atta',
        'subTitle': 'From ₹249',
        'image': 'assets/images/atta.jpeg',
      },
      {
        'title': 'Fortune Oil',
        'subTitle': 'Flat 30% Off',
        'image': 'assets/images/oil.jpeg',
      },
      {
        'title': 'Tata Salt',
        'subTitle': 'Best Price',
        'image': 'assets/images/salt.jpeg',
      },
    ];

    return Scaffold(
      backgroundColor: AppColors.backgroundLightGrey,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: AppColors.groceryHeaderGradient,
            stops: [0.18, 0.18],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [

              // APP CHIPS
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    MiniAppChip(
                      labelTitle: 'Flipkart',
                      displayIcon: Icons.flash_on,
                      isCurrentlySelected: false,
                      actionCallback: () => Navigator.pop(context),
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
                      isCurrentlySelected: true,
                      actionCallback: () {},
                    ),
                  ],
                ),
              ),


              const AddressCoinStrip(),


              const CustomSearchAppBar(
                activeSearchQuery: 'Search groceries',
              ),


              Expanded(
                child: ListView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  children: [


                    Container(
                      height: 165,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        image: const DecorationImage(
                          image: AssetImage(
                            'assets/images/grocerybanner.jpeg',
                          ),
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


                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 12,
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
                        children: const [
                          CategoryGridCard(
                            matrixTitle: 'Tea',
                            image: AssetImage('assets/images/tea.jpeg'),
                          ),
                          CategoryGridCard(
                            matrixTitle: 'Milk',
                            image: AssetImage('assets/images/milk.jpeg'),
                          ),
                          CategoryGridCard(
                            matrixTitle: 'Ghee',
                            image: AssetImage('assets/images/ghee.jpeg'),
                          ),
                          CategoryGridCard(
                            matrixTitle: 'Maggi',
                            image: AssetImage('assets/images/maggi.jpeg'),
                          ),
                          CategoryGridCard(
                            matrixTitle: 'Oil',
                            image: AssetImage('assets/images/oil.jpeg'),
                          ),
                          CategoryGridCard(
                            matrixTitle: 'Rice',
                            image: AssetImage('assets/images/rice.jpeg'),
                          ),
                          CategoryGridCard(
                            matrixTitle: 'Noodles',
                            image: AssetImage('assets/images/maggi.jpeg'),
                          ),
                          CategoryGridCard(
                            matrixTitle: 'Masala',
                            image: AssetImage('assets/images/masala.jpeg'),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),


                    const Text(
                      'Buy Again',
                      style: TextStyle(
                        fontSize: 14.5,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 10),

                    SizedBox(
                      height: 115,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: [
                          _buildImageCardItem(
                            'Milk',
                            'assets/images/milk.jpeg',
                          ),
                          _buildImageCardItem(
                            'Tea',
                            'assets/images/tea.jpeg',
                          ),
                          _buildImageCardItem(
                            'Rice',
                            'assets/images/rice.jpeg',
                          ),
                          _buildImageCardItem(
                            'Oil',
                            'assets/images/oil.jpeg',
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 12),

                    FKSalePromoCard(
                      cardHeading: 'Grocery Deals',
                      promoItemsList: groceryPromoItems,
                    ),

                    const SizedBox(height: 10),

                    // -------- BANNER --------
                    Container(
                      height: 155,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        image: const DecorationImage(
                          image: AssetImage(
                            'assets/images/grocery_offer.jpeg',
                          ),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),


                    FKSalePromoCard(
                      cardHeading: 'Top Brands',
                      promoItemsList: groceryPromoItems,
                    ),

                    const SizedBox(height: 12),


                    Container(
                      height: 165,
                      margin: const EdgeInsets.only(bottom: 24),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        image: const DecorationImage(
                          image: AssetImage(
                            'assets/images/grocerybanner.jpeg',
                          ),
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
