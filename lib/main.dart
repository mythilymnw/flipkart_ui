import 'package:flutter/material.dart';
import 'constants/app_colors.dart';
import 'screens/home_store_screen.dart';
import 'screens/grocery_hub_screen.dart';
import 'screens/iphone_screen.dart';  
import 'screens/samsung_screen.dart'; 
import 'widgets/bottom_nav_bar.dart';
import 'screens/check_out_card_screen.dart';


void main() {
  runApp(const FlipkartAppClone());
}

class FlipkartAppClone extends StatelessWidget {
  const FlipkartAppClone({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flipkart UI Clone',
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.backgroundLightGrey,
        primaryColor: AppColors.flipkartBlue,
        useMaterial3: true,
      ),
      home: const MainApplicationWrapper(),
    );
  }
}

class MainApplicationWrapper extends StatefulWidget {
  const MainApplicationWrapper({super.key});

  @override
  State<MainApplicationWrapper> createState() => _MainApplicationWrapperState();
}

class _MainApplicationWrapperState extends State<MainApplicationWrapper> {
  int _activeTabIndex = 0;

  
  late final List<Widget> _appTabsList = [
    const HomeStoreScreen(),     
    const GroceryHubScreen(),    
    const IphoneScreen(),    
    const SamsungScreen(), 
     const CheckoutCartScreen(),  
     
    const Center(child: Text('Cart Settings View', style: TextStyle(fontWeight: FontWeight.bold))), // Tab 4 (Cart Icon)
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _activeTabIndex,
        children: _appTabsList,
      ),
      bottomNavigationBar: FKBottomNavigationBar(
        activeTabStateIndex: _activeTabIndex,
        onTabChange: (int clickedIndex) {
          setState(() {
            _activeTabIndex = clickedIndex;
          });
        },
      ),
    );
  }
}

