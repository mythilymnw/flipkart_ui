
import 'package:flutter/material.dart';
import '../widgets/play/live_card_widget.dart';
import '../widgets/play/video_card_widget.dart';
import '../widgets/bottom_nav_bar.dart';

class PlayScreen extends StatefulWidget {
  const PlayScreen({super.key});

  @override
  State<PlayScreen> createState() => _PlayScreenState();
}

class _PlayScreenState extends State<PlayScreen> {
  
  int _currentIndex = 1; 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Section
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                child: Text(
                  'Play',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              // Live Horizontal List
              SizedBox(
                height: 180,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                
                  padding: const EdgeInsets.symmetric(horizontal: 12.0), 
                  children: const [
                    LiveCardWidget(
                      title: 'Household Steals',
                      promoText: 'Extra 20% Off',
                      imagePath: 'assets/images/house_hold.jpeg',
                    ),
                    LiveCardWidget(
                      title: 'Signature Ethnic ...',
                      promoText: 'Extra 20% Off',
                      imagePath: 'assets/images/ethnic.jpeg',
                    ),
                    LiveCardWidget(
                      title: 'Temple-Ready S...',
                      promoText: 'Curated By Creators',
                      imagePath: 'assets/images/temple_ready.jpeg',
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Section Title
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.0),
                child: Text(
                  'Videos for you',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // Video Grid
              Padding(
                
                padding: const EdgeInsets.symmetric(horizontal: 12.0), 
                child: GridView.count(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: 2,
                  childAspectRatio: 0.62,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 12,
                  children: const [
                    VideoCardWidget(
                      views: '7.6L',
                      overlayTitle: 'HIMALAYA Ayurveda Skin Soap',
                      brandName: 'Himalaya',
                      likes: '679',
                      imagePath: 'assets/images/himalaya.jpeg',
                    ),
                    VideoCardWidget(
                      views: '67.4K',
                      overlayTitle: 'Story Book For Kid',
                      brandName: 'Pure Beats',
                      likes: '220',
                      imagePath: 'assets/images/story.jpeg',
                    ),
                    VideoCardWidget(
                      views: '1.5K',
                      overlayTitle: 'Premium Quality Jeans under budget',
                      brandName: 'Flipkart',
                      likes: '1.2K',
                      imagePath: 'assets/images/fashion.jpeg',
                    ),
                    VideoCardWidget(
                      views: '267',
                      overlayTitle: 'Stylish footwear collection',
                      brandName: 'Footwear Hub',
                      likes: '45',
                      imagePath: 'assets/images/shoes.webp',
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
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
}
