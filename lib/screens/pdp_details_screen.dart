import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../widgets/custom_app_bar.dart';
import '../widgets/variant_selection_bar.dart';
import '../widgets/sticky_action_footer.dart';

class PdpDetailsScreen extends StatelessWidget {
  final Map<String, dynamic> itemDetailsData;

  const PdpDetailsScreen({
    super.key,
    required this.itemDetailsData,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomSearchAppBar(
        activeSearchQuery: '',
        renderBackNavigation: true,
        onBackTap: () => Navigator.pop(context),
      ),
      body: Column(
        children: [

          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [


                Container(
                  height: 280,
                  color: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  child: Center(
                    child: Image.asset(
                      (itemDetailsData['image'] ??
                          'assets/images/placeholder.png')
                          .toString(),
                      fit: BoxFit.contain,
                      errorBuilder: (_, __, ___) => const Icon(
                        Icons.phone_android_rounded,
                        size: 140,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 8),


                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 24,
                      height: 6,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade500,
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                    const SizedBox(width: 4),
                    CircleAvatar(radius: 3, backgroundColor: Colors.grey.shade300),
                    const SizedBox(width: 4),
                    CircleAvatar(radius: 3, backgroundColor: Colors.grey.shade300),
                    const SizedBox(width: 4),
                    CircleAvatar(radius: 3, backgroundColor: Colors.grey.shade300),
                  ],
                ),

                const SizedBox(height: 16),


                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                  child: Text(
                    'Select Variant',
                    style: TextStyle(
                      color: AppColors.textGreySecondary,
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),

                VariantSelectionBar(
                  varianceLabel:
                  'Color: ${itemDetailsData['colorName'] ?? ''}',
                  countString:
                  '${itemDetailsData['colorCount'] ?? 0} more >',
                ),

                VariantSelectionBar(
                  varianceLabel:
                  'Storage: ${itemDetailsData['storageSize'] ?? ''}',
                  countString:
                  '${itemDetailsData['storageCount'] ?? 0} more >',
                ),

                const Divider(
                  height: 1,
                  thickness: 1,
                  color: AppColors.containerBorderGrey,
                ),

                const SizedBox(height: 14),


                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      Text(
                        itemDetailsData['title'] ?? '',
                        style: const TextStyle(
                          fontSize: 14.5,
                          color: AppColors.textBlackPrimary,
                          fontWeight: FontWeight.w400,
                        ),
                      ),

                      const SizedBox(height: 8),

                      Row(
                        children: [
                          Row(
                            children: List.generate(
                              5,
                                  (i) => const Icon(
                                Icons.star,
                                color: Colors.orange,
                                size: 14,
                              ),
                            ),
                          ),
                          const SizedBox(width: 4),
                          Text(
                            '${itemDetailsData['ratingScore'] ?? ''}',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 12.5,
                            ),
                          ),
                          const SizedBox(width: 4),
                          Text(
                            'Excellent • ${itemDetailsData['reviewsCount'] ?? ''} ratings',
                            style: const TextStyle(
                              color: AppColors.flipkartBlue,
                              fontSize: 12.5,
                            ),
                          ),
                        ],
                      ),

                      const Divider(height: 32),


                      Text(
                        '₹ ${itemDetailsData['emiMonthlyPrice'] ?? '0'}/month',
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 8),

                      const Row(
                        children: [
                          Text(
                            'Cost EMI plan options with credit cards. ',
                            style: TextStyle(
                              fontSize: 12,
                              color: AppColors.textGreySecondary,
                            ),
                          ),
                          Text(
                            'Details',
                            style: TextStyle(
                              color: AppColors.flipkartBlue,
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 14),


                      Row(
                        crossAxisAlignment: CrossAxisAlignment.baseline,
                        textBaseline: TextBaseline.alphabetic,
                        children: [
                          const Icon(
                            Icons.arrow_downward,
                            color: AppColors.offerGreen,
                            size: 14,
                          ),
                          Text(
                            '${itemDetailsData['discountPercentage'] ?? 0}% ',
                            style: const TextStyle(
                              color: AppColors.offerGreen,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            '₹ ${itemDetailsData['strikePrice'] ?? 0} ',
                            style: const TextStyle(
                              decoration: TextDecoration.lineThrough,
                              color: AppColors.textGreySecondary,
                            ),
                          ),
                          Text(
                            '₹ ${itemDetailsData['actualPrice'] ?? 0}',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 10),


                      Row(
                        children: [
                          Text(
                            'Or Pay ₹ ${itemDetailsData['coinAlternativeCashPrice'] ?? 0} + ',
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.amber.shade400,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Row(
                              children: [
                                Icon(
                                  Icons.monetization_on,
                                  size: 10,
                                  color: Colors.orange,
                                ),
                                SizedBox(width: 2),
                                Text(
                                  '100',
                                  style: TextStyle(
                                    fontSize: 9,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 14),

                      const Text(
                        '+ ₹ 109 Secure Packaging Fee',
                        style: TextStyle(fontSize: 11.5),
                      ),

                      const SizedBox(height: 6),

                      const Text(
                        '5% Cashback with Flipkart Axis Bank Credit Card',
                        style: TextStyle(
                          fontSize: 11.5,
                          color: AppColors.textGreySecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),


          StickyActionFooter(
            calculatedEmiString:
            itemDetailsData['emiMonthlyPrice'] ?? '0',
            executionCallback: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Item added to cart! Routing to checkout...'),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}