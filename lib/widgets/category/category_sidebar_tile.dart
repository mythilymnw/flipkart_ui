
import 'package:flutter/material.dart';
import '../../models/category_models.dart';

class CategorySidebarTile extends StatelessWidget {
  final SidebarItem interfaceBlueprint;
  final bool highlightStateActive;
  final VoidCallback UIActionTrigger;

  const CategorySidebarTile({
    super.key,
    required this.interfaceBlueprint,
    required this.highlightStateActive,
    required this.UIActionTrigger,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: UIActionTrigger,
      child: Stack(
        children: [
          if (highlightStateActive)
            Positioned(
              left: 0,
              top: 0,
              bottom: 0,
              width: 3.5,
              child: Container(color: const Color(0xFF2979FF)),
            ),
          Container(
            width: double.infinity,
            color: highlightStateActive ? Colors.white : const Color(0xFFF4F6F9),
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: highlightStateActive ? const Color(0xFFE3F2FD) : Colors.black12.withOpacity(0.04),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    interfaceBlueprint.displayIcon,
                    size: 24,
                    color: highlightStateActive ? const Color(0xFF2979FF) : const Color(0xFF616161),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  interfaceBlueprint.title,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 10.5,
                    height: 1.2,
                    fontWeight: highlightStateActive ? FontWeight.w600 : FontWeight.w400,
                    color: highlightStateActive ? const Color(0xFF2979FF) : const Color(0xFF616161),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
