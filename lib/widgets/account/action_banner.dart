import 'package:flutter/material.dart';

class ActionBanner extends StatelessWidget {
  const ActionBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      color: const Color.fromARGB(255, 237, 244, 255), 
      child: Row(
        children: [
          const Icon(Icons.mail_outline, color: Colors.orange, size: 28),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Text(
                      'Add/Verify your Email', 
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.black87),
                    ),
                    const SizedBox(width: 4),
                  
                    const Text(
                      '•', 
                      style: TextStyle(
                        color: Color.fromARGB(255, 171, 15, 4), 
                        fontSize: 27, 
                        fontWeight: FontWeight.bold,
                        height: 0.8, 
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                const Text(
                  'Get latest updates of your orders', 
                  style: TextStyle(color: Colors.black54, fontSize: 12),
                ),
              ],
            ),
          ),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF1A73E8), 
              elevation: 0,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
            ),
            child: const Text(
              'Update', 
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }
}
