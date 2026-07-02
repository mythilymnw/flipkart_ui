import 'package:flutter/material.dart';

class MenuGrid extends StatelessWidget {
  const MenuGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      child: GridView.count(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisCount: 2,
        
        childAspectRatio: 3.2, 
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        children: [
          _buildGridItem(Icons.all_inbox_outlined, 'Orders'),
          _buildGridItem(Icons.favorite_border, 'Wishlist'),
          _buildGridItem(Icons.card_giftcard, 'Coupons'),
          _buildGridItem(Icons.help_outline, 'Help Center'),
        ],
      ),
    );
  }

  Widget _buildGridItem(IconData icon, String title) {
    return Container(
     
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color.fromARGB(255, 224, 224, 224), width: 1),
        borderRadius: BorderRadius.circular(8), 
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start, 
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(
            icon, 
            color: const Color(0xFF1A73E8), 
            size: 23, 
          ),
          const SizedBox(width: 8), 
          Text(
            title, 
            style: const TextStyle(
              fontSize: 15, 
              fontWeight: FontWeight.w600, 
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}
