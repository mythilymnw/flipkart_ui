import 'package:flutter/material.dart';

class SidebarItem {
  final String title;
  final IconData displayIcon; 

  const SidebarItem({
    required this.title,
    required this.displayIcon,
  });
}

class StoreItem {
  final String storeTitle;
  final String assetImagePath; 

  const StoreItem({
    required this.storeTitle,
    required this.assetImagePath,
  });
}

class ProductItem {
  final String modelName;
  final String interactiveActionLabel;
  final String assetImagePath; 

  const ProductItem({
    required this.modelName,
    required this.interactiveActionLabel,
    required this.assetImagePath,
  });
}

