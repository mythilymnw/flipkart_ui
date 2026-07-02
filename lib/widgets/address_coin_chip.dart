import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class AddressCoinStrip extends StatelessWidget {
  const AddressCoinStrip({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 6.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Expanded(
            child: Row(
              children: [
                Icon(Icons.home_outlined, size: 18, color: AppColors.textBlackPrimary),
                SizedBox(width: 6),
                Expanded(
                  child: Text(
                    'Home : 13 -22B Nagercoil,kanyakumari,Tamilnadu>',
                    style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w500, color: AppColors.textBlackPrimary),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.grey.shade300),
            ),
            child: const Row(
              children: [
                Icon(Icons.monetization_on, color: Colors.orange, size: 13),
                SizedBox(width: 4),
                Text('16', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: AppColors.textBlackPrimary)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
