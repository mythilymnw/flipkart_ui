import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../screens/pdp_details_screen.dart';

class ProductSearchTile extends StatelessWidget {
  final String itemFullName;
  final String reviewCount;
  final String dropPercent;
  final String initialStrikePrice;
  final String clearPayablePrice;
  final String primaryBankOffer;
  final String phoneImage;

  const ProductSearchTile({
    super.key,
    required this.itemFullName,
    required this.reviewCount,
    required this.dropPercent,
    required this.initialStrikePrice,
    required this.clearPayablePrice,
    required this.primaryBankOffer,
    required this.phoneImage,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        final Map<String, dynamic> itemDetailsData = {
          'title': itemFullName,
          'image': phoneImage,
          'ratingScore': '4.6',
          'reviewsCount': reviewCount,
          'emiMonthlyPrice':
          clearPayablePrice.contains('62,990') ? '10,499' : '2,917',
          'discountPercentage': dropPercent.replaceAll('%', ''),
          'strikePrice': initialStrikePrice,
          'actualPrice': clearPayablePrice,
          'coinAlternativeCashPrice': clearPayablePrice,
          'colorName':
          itemFullName.contains('S24') ? 'Titanium Black' : 'Midnight Black',
          'colorCount': 6,
          'storageSize': '256 GB',
          'storageCount': 3,
        };

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                PdpDetailsScreen(itemDetailsData: itemDetailsData),
          ),
        );
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 105,
              height: 135,
              child: Image.asset(
                phoneImage,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) => const Icon(
                  Icons.phone_android_rounded,
                  size: 60,
                  color: Colors.grey,
                ),
              ),
            ),

            const SizedBox(width: 12),

            // 📊 PRODUCT DETAILS
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    itemFullName,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 12.5,
                      color: Colors.black87,
                      fontWeight: FontWeight.w400,
                      height: 1.25,
                    ),
                  ),

                  const SizedBox(height: 3),


                  Row(
                    children: [
                      Row(
                        children: List.generate(
                          5,
                              (index) => const Icon(
                            Icons.star,
                            color: Colors.orange,
                            size: 12.5,
                          ),
                        ),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '($reviewCount)',
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 11,
                        ),
                      ),
                      const SizedBox(width: 6),


                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 4, vertical: 1),
                        decoration: BoxDecoration(
                          color: AppColors.assuredBlueBadge,
                          borderRadius: BorderRadius.circular(2),
                        ),
                        child: const Row(
                          children: [
                            Text(
                              'f ',
                              style: TextStyle(
                                color: Colors.amber,
                                fontSize: 8,
                                fontWeight: FontWeight.bold,
                                fontStyle: FontStyle.italic,
                              ),
                            ),
                            Text(
                              'Assured',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 8,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 5),


                  Row(
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      const Icon(
                        Icons.arrow_downward,
                        color: AppColors.offerGreen,
                        size: 12,
                      ),
                      Text(
                        '$dropPercent ',
                        style: const TextStyle(
                          color: AppColors.offerGreen,
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        '₹$initialStrikePrice ',
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 13,
                          decoration: TextDecoration.lineThrough,
                        ),
                      ),
                      Text(
                        '₹$clearPayablePrice',
                        style: const TextStyle(
                          color: Colors.black,
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 4),


                  Row(
                    children: [
                      const Icon(
                        Icons.label,
                        color: AppColors.flipkartBlue,
                        size: 14,
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          primaryBankOffer,
                          style: const TextStyle(
                            color: AppColors.flipkartBlue,
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 2),

                  const Text(
                    'Upto 3,250 Off on Exchange',
                    style: TextStyle(color: Colors.black87, fontSize: 11),
                  ),

                  const SizedBox(height: 4),


                  Row(
                    children: [
                      const Icon(
                        Icons.local_shipping_outlined,
                        color: Colors.black87,
                        size: 14,
                      ),
                      const SizedBox(width: 4),
                      const Text(
                        'EXPRESS 2 day delivery',
                        style: TextStyle(fontSize: 11, color: Colors.black87),
                      ),
                    ],
                  ),

                  const SizedBox(height: 2),

                  const Text(
                    '1 year warranty by SAMSUNG',
                    style: TextStyle(color: Colors.grey, fontSize: 11),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}



