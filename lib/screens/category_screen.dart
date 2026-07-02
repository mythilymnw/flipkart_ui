import 'package:flutter/material.dart';
import '../models/category_models.dart';
import '../widgets/category/category_sidebar_tile.dart';
import '../widgets/category/popular_store_badge.dart';
import '../widgets/category/launch_product_card.dart';
import '../widgets/bottom_nav_bar.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  int _activeSideMenuSelectionIndex = 0;
  int _currentIndex = 1;

 
  final List<SidebarItem> _sidebarRegistry = [
    const SidebarItem(title: 'For You', displayIcon: Icons.local_mall_outlined),
    const SidebarItem(title: 'Fashion', displayIcon: Icons.checkroom_outlined),
    const SidebarItem(title: 'Mobiles', displayIcon: Icons.smartphone_outlined),
    const SidebarItem(title: 'Appliances', displayIcon: Icons.blender_outlined),
    const SidebarItem(title: 'Electronics', displayIcon: Icons.tv_outlined),
    const SidebarItem(title: 'Smart Gadgets', displayIcon: Icons.watch_outlined),
    const SidebarItem(title: 'Home', displayIcon: Icons.home_outlined),
    const SidebarItem(title: 'Beauty &\nPersonal Care', displayIcon: Icons.content_cut_outlined),
    const SidebarItem(title: 'Toys & Baby\nCare', displayIcon: Icons.child_care_outlined),
  ];

  
  final List<StoreItem> _popularStores = [
    const StoreItem(
      storeTitle: 'Starts 4th July', 
      assetImagePath: 'assets/images/goat_sale.jpeg',
    ), 
    const StoreItem(
      storeTitle: 'Live now', 
      assetImagePath: 'assets/images/grocerybanner.jpeg',
    ), 
    const StoreItem(
      storeTitle: 'Flipkart Minutes', 
      assetImagePath: 'assets/images/img_minutes.jpeg',
    ), 
  ];

  
  final List<ProductItem> _productLaunchCatalog = [
    const ProductItem(modelName: 'Kayano 33', interactiveActionLabel: 'SHOP NOW', assetImagePath: 'assets/images/shoes.webp'),
    const ProductItem(modelName: 'Nova 2 Pro 5G', interactiveActionLabel: 'NOTIFY ME', assetImagePath: 'assets/images/samsung.jpeg'),
    const ProductItem(modelName: 'Nova 2 Neo 5G', interactiveActionLabel: 'NOTIFY ME', assetImagePath: 'assets/images/mobilecase.jpeg'),
    const ProductItem(modelName: 'Phone (4b)', interactiveActionLabel: 'NOTIFY ME', assetImagePath: 'assets/images/phone.jpeg'),
    const ProductItem(modelName: 'ONMO+ Smart console', interactiveActionLabel: 'BUY NOW', assetImagePath: 'assets/images/laptop.jpeg'),
    const ProductItem(modelName: 'Moto Pad 70 Pro', interactiveActionLabel: 'NOTIFY ME', assetImagePath: 'assets/images/samsung.jpeg'),
    const ProductItem(modelName: 'OnePlus Nord Buds 4', interactiveActionLabel: 'BUY NOW', assetImagePath: 'assets/images/sony.jpeg'),
    const ProductItem(modelName: 'VZY TVs', interactiveActionLabel: 'BUY NOW', assetImagePath: 'assets/images/laptop.jpeg'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        title: const Text(
          'All Categories',
          style: TextStyle(color: Colors.black87, fontSize: 19, fontWeight: FontWeight.w600),
        ),
        actions: [
          IconButton(icon: const Icon(Icons.search, color: Colors.black, size: 26), onPressed: () {}),
          IconButton(icon: const Icon(Icons.camera_alt_outlined, color: Colors.black, size: 26), onPressed: () {}),
          Stack(
            alignment: Alignment.center,
            children: [
              IconButton(icon: const Icon(Icons.shopping_cart_outlined, color: Colors.black, size: 26), onPressed: () {}),
              Positioned(
                right: 3,
                top: 5,
                child: Container(
                  padding: const EdgeInsets.all(3),
                  decoration: const BoxDecoration(color: Color(0xFFE91E63), shape: BoxShape.circle),
                  constraints: const BoxConstraints(minWidth: 17, minHeight: 17),
                  child: const Text(
                    '23',
                    style: TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 6),
        ],
      ),
      body: Row(
        children: [
          // Sidebar menu
          Container(
            width: 86,
            color: const Color(0xFFF4F6F9),
            child: ListView.builder(
              physics: const BouncingScrollPhysics(),
              itemCount: _sidebarRegistry.length,
              itemBuilder: (context, index) {
                return CategorySidebarTile(
                  interfaceBlueprint: _sidebarRegistry[index],
                  highlightStateActive: _activeSideMenuSelectionIndex == index,
                  UIActionTrigger: () => setState(() => _activeSideMenuSelectionIndex = index),
                );
              },
            ),
          ),

         
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.only(left: 14, right: 14, top: 12, bottom: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _generateStructuralSectionLabel('Popular Store'),
                  const SizedBox(height: 12),
                  
                  
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: _popularStores.map((store) => PopularStoreBadge(presentationConfig: store)).toList(),
                  ),
                  const SizedBox(height: 14),
                  
                
                  const PopularStoreBadge(
                    presentationConfig: StoreItem(
                      storeTitle: 'Grocery',
                      assetImagePath: 'assets/images/grocery.jpeg',
                    ),
                  ),
                  
                  const SizedBox(height: 24),
                  _generateStructuralSectionLabel('New & Upcoming Launches'),
                  const SizedBox(height: 12),
                  
                  
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 16,
                      childAspectRatio: 0.64,
                    ),
                    itemCount: _productLaunchCatalog.length + 1, 
                    itemBuilder: (context, index) {
                      if (index == _productLaunchCatalog.length) {
                        return _generateTerminalViewAllActionBlock();
                      }
                      return LaunchProductCard(layoutProperties: _productLaunchCatalog[index]);
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: FKBottomNavigationBar(
        activeTabStateIndex: _currentIndex,
        onTabChange: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
    );
  }

  Widget _generateStructuralSectionLabel(String textContent) {
    return Text(
      textContent,
      style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.black, letterSpacing: 0.1),
    );
  }

  Widget _generateTerminalViewAllActionBlock() {
    return Column(
      children: [
        Expanded(
          child: Container(
            width: double.infinity,
            decoration: const BoxDecoration(color: Color(0xFFEEF3FC), shape: BoxShape.circle),
            child: const Icon(Icons.arrow_downward, color: Color(0xFF2979FF), size: 26),
          ),
        ),
        const SizedBox(height: 8),
        const Text('View All', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: Colors.black87)),
        const SizedBox(height: 14),
      ],
    );
  }
}

