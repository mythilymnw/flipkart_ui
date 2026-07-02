import 'package:flutter/material.dart';

class VideoCardWidget extends StatelessWidget {
  final String views;
  final String overlayTitle;
  final String brandName;
  final String likes;
  final String imagePath;

  const VideoCardWidget({
    super.key,
    required this.views,
    required this.overlayTitle,
    required this.brandName,
    required this.likes,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.asset(imagePath, fit: BoxFit.cover),
                // View Count Overlay
                Positioned(
                  top: 8,
                  left: 8,
                  child: Row(
                    children: [
                      const Icon(Icons.play_arrow_outlined, color: Colors.white, size: 16),
                      const SizedBox(width: 2),
                      Text(
                        views,
                        style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                ),
                
                Positioned(
                  bottom: 12,
                  left: 8,
                  right: 8,
                  child: Text(
                    overlayTitle,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      shadows: [Shadow(color: Colors.black, blurRadius: 4)],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                const CircleAvatar(
                  radius: 10,
                  backgroundColor: Colors.blueGrey,
                  child: Icon(Icons.person, size: 12, color: Colors.white),
                ),
                const SizedBox(width: 6),
                SizedBox(
                  width: 75,
                  child: Text(
                    brandName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w500),
                  ),
                ),
              ],
            ),
            Row(
              children: [
                const Icon(Icons.favorite_border, color: Colors.white, size: 14),
                const SizedBox(width: 2),
                Text(
                  likes,
                  style: const TextStyle(color: Colors.white70, fontSize: 11),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
