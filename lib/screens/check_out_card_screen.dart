import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../widgets/custom_app_bar.dart';

class CheckoutCartScreen extends StatefulWidget {
  const CheckoutCartScreen({super.key});

  @override
  State<CheckoutCartScreen> createState() => _CheckoutCartScreenState();
}

class _CheckoutCartScreenState extends State<CheckoutCartScreen> {
  int itemQuantity = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLightGrey,

      appBar: CustomSearchAppBar(
        activeSearchQuery: 'Shopping Cart',
        renderBackNavigation: true,
        onBackTap: () {

          if (Navigator.canPop(context)) {
            Navigator.pop(context);
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Use Bottom Navigation Tabs to switch views'),
              ),
            );
          }
        },
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(12.0),
              children: [

                Card(
                  elevation: 0,
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                    side: const BorderSide(
                      color: AppColors.containerBorderGrey,
                      width: 0.8,
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [

                            Container(
                              width: 75,
                              height: 95,
                              decoration: BoxDecoration(
                                color: Colors.grey.shade50,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: const Icon(
                                Icons.phone_android_rounded,
                                size: 54,
                                color: Colors.black45,
                              ),
                            ),
                            const SizedBox(width: 14),

                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Apple iPhone 14 (Midnight Black, 256GB)',
                                    style: TextStyle(
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.w500,
                                      color: AppColors.textBlackPrimary,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  const SizedBox(height: 3),
                                  const Text(
                                    'Seller: RetailNet Vendor',
                                    style: TextStyle(
                                      color: AppColors.textGreySecondary,
                                      fontSize: 11.5,
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.baseline,
                                    textBaseline: TextBaseline.alphabetic,
                                    children: [
                                      Text(
                                        '₹${(62990 * itemQuantity).toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},')}',
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 16,
                                          color: AppColors.textBlackPrimary,
                                        ),
                                      ),
                                      const SizedBox(width: 6),
                                      const Text(
                                        '₹69,990',
                                        style: TextStyle(
                                          color: AppColors.textGreySecondary,
                                          fontSize: 12,
                                          decoration:
                                              TextDecoration.lineThrough,
                                        ),
                                      ),
                                      const SizedBox(width: 6),
                                      const Text(
                                        '9% Off',
                                        style: TextStyle(
                                          color: AppColors.offerGreen,
                                          fontSize: 12,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const Divider(
                          height: 24,
                          color: AppColors.containerBorderGrey,
                        ),


                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                _buildQuantityButton(Icons.remove, () {
                                  if (itemQuantity > 1)
                                    setState(() => itemQuantity--);
                                }),
                                Container(
                                  width: 44,
                                  alignment: Alignment.center,
                                  child: Text(
                                    '$itemQuantity',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                                _buildQuantityButton(
                                  Icons.add,
                                  () => setState(() => itemQuantity++),
                                ),
                              ],
                            ),
                            TextButton(
                              onPressed: () {},
                              child: const Text(
                                'Remove Item',
                                style: TextStyle(
                                  color: Colors.redAccent,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 14),


                Card(
                  elevation: 0,
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                    side: const BorderSide(
                      color: AppColors.containerBorderGrey,
                      width: 0.8,
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(14.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'PRICE DETAILS',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: AppColors.textGreySecondary,
                            fontSize: 12,
                            letterSpacing: 0.5,
                          ),
                        ),
                        const Divider(
                          height: 20,
                          color: AppColors.containerBorderGrey,
                        ),
                        _buildLedgerRow(
                          'Price ($itemQuantity item)',
                          '₹${69990 * itemQuantity}',
                        ),
                        const SizedBox(height: 12),
                        _buildLedgerRow(
                          'Discount',
                          '-₹${7000 * itemQuantity}',
                          textValColor: AppColors.offerGreen,
                        ),
                        const SizedBox(height: 12),
                        _buildLedgerRow('Secured Packaging Fee', '₹109'),
                        const SizedBox(height: 12),
                        _buildLedgerRow(
                          'Delivery Charges',
                          'FREE',
                          textValColor: AppColors.offerGreen,
                        ),
                        const Divider(
                          height: 24,
                          color: AppColors.containerBorderGrey,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Total Amount',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                                color: AppColors.textBlackPrimary,
                              ),
                            ),
                            Text(
                              '₹${((62990 * itemQuantity) + 109).toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},')}',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                color: AppColors.textBlackPrimary,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),


          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            height: 64,
            decoration: BoxDecoration(
              color: Colors.white,
              border: const Border(
                top: BorderSide(
                  color: AppColors.containerBorderGrey,
                  width: 0.8,
                ),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.04),
                  blurRadius: 4,
                  offset: const Offset(0, -2),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '₹${((62990 * itemQuantity) + 109).toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},')}',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 17,
                        color: AppColors.textBlackPrimary,
                      ),
                    ),
                    const Text(
                      'View price breakdown',
                      style: TextStyle(
                        fontSize: 10.5,
                        color: AppColors.flipkartBlue,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFB641B),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 12,
                    ),
                  ),
                  child: const Text(
                    'PLACE ORDER',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuantityButton(IconData icon, VoidCallback tapAction) {
    return InkWell(
      onTap: tapAction,
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.containerBorderGrey, width: 1),
        ),
        child: Icon(icon, size: 16, color: AppColors.textBlackPrimary),
      ),
    );
  }

  Widget _buildLedgerRow(
    String criteria,
    String monetaryVal, {
    Color textValColor = AppColors.textBlackPrimary,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          criteria,
          style: const TextStyle(
            fontSize: 13,
            color: AppColors.textBlackPrimary,
          ),
        ),
        Text(
          monetaryVal,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: textValColor,
          ),
        ),
      ],
    );
  }
}
