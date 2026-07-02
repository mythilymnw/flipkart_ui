import 'package:flutter/material.dart';
import '../widgets/account/header_profile_card.dart';
import '../widgets/account/menu_grid.dart';
import '../widgets/account/action_banner.dart';
import '../widgets/account/section_header.dart';
import '../widgets/account/custom_list_option.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100, 
      body: SafeArea(
        child: ListView(
          children: [
            
            const HeaderProfileCard(name: 'UserProfile name', coins: 0),

            
            const MenuGrid(),
            const SizedBox(height: 8),
            const ActionBanner(),
            
           
            const SectionHeader(title: 'Finance Options'),
            const CustomListOption(
              icon: Icons.account_balance_wallet_outlined,
              title: 'Flipkart Personal Loan',
              subtitle: 'Instant Cash upto ₹10,00,000',
            ),
            const CustomListOption(
              icon: Icons.credit_card,
              title: 'Flipkart EMI - Only For You !',
              subtitle: 'Unlock ₹1 lakh | No Cost EMI*',
            ),
            const CustomListOption(
              icon: Icons.credit_card_outlined,
              title: 'Apply Now for Flipkart SBI Credit Card',
              subtitle: '5% Cashback | ₹750 Flipkart Gift Card & ₹500 Cleartrip Voucher',
            ),

          
            const SectionHeader(title: 'Finance On UPI'),
            const CustomListOption(
              icon: Icons.qr_code_scanner,
              title: 'superCard | Buy Now Pay later in 3',
              subtitle: 'Enjoy 3% cashback | Activate Fk UPI and pay in 3 months',
            ),
            
            
            const SectionHeader(title: 'Recently Viewed Stores'),
            Container(
              height: 120,
              color: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 8),
                children: [
                  _buildViewedStoreItem('Face Wash', 'assets/images/himalaya.jpeg'),
                  _buildViewedStoreItem('Wallpapers', 'assets/images/samsung.jpeg'),
                  _buildViewedStoreItem('Stickers', 'assets/images/fashion.jpeg'),
                ],
              ),
            ),

           
            const SectionHeader(title: 'Account Settings'),
            const CustomListOption(icon: Icons.stars_outlined, title: 'Flipkart Plus'),
            const CustomListOption(icon: Icons.phonelink_setup, title: 'Manage Devices'),
            const CustomListOption(icon: Icons.person_outline, title: 'Edit Profile'),
            const CustomListOption(icon: Icons.payment, title: 'Saved Credit / Debit & Gift Cards'),
            const CustomListOption(icon: Icons.location_on_outlined, title: 'Saved Addresses'),
            const CustomListOption(icon: Icons.translate, title: 'Select Language'),
            const CustomListOption(icon: Icons.notifications_none, title: 'Notification Settings'),
            const CustomListOption(icon: Icons.privacy_tip_outlined, title: 'Privacy Center'),

           
            const SectionHeader(title: 'My Activity'),
            const CustomListOption(icon: Icons.rate_review_outlined, title: 'Reviews'),
            const CustomListOption(icon: Icons.question_answer_outlined, title: 'Questions & Answers'),

            
            const SectionHeader(title: 'Earn with Flipkart'),
            const CustomListOption(icon: Icons.storefront, title: 'Sell on Flipkart'),

            
            const SectionHeader(title: 'Feedback & Information'),
            const CustomListOption(icon: Icons.description_outlined, title: 'Terms, Policies and Licenses'),
            const CustomListOption(icon: Icons.help_center_outlined, title: 'Browse FAQs'),

            
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
              child: OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: Colors.grey.shade300),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                  backgroundColor: Colors.white,
                ),
                child: const Text('Log Out', style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 3, 
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.blue.shade700,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.play_circle_outline), label: 'Play'),
          BottomNavigationBarItem(icon: Icon(Icons.grid_view), label: 'Categories'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Account'),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart_outlined), label: 'Cart'),
        ],
      ),
    );
  }

  
  Widget _buildViewedStoreItem(String label, String assetPath) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Column(
        children: [
          Container(
            height: 72,
            width: 72,
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              border: Border.all(color: Colors.grey.shade200, width: 1),
              borderRadius: BorderRadius.circular(8), 
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(7), 
              child: Image.asset(
                assetPath,
                fit: BoxFit.cover, 
                errorBuilder: (context, error, stackTrace) {
                  // Fallback fallback asset if target file pathway configuration fails
                  return const Icon(Icons.image_outlined, color: Colors.grey);
                },
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            label, 
            style: const TextStyle(
              fontSize: 12, 
              fontWeight: FontWeight.w400,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}
