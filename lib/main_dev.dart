import 'package:flutter/material.dart';
import 'constants/app_colors.dart';
// import 'screens/play_screen.dart';
// import 'screens/category_screen.dart';
import 'screens/account_screen.dart';

void main() {
  runApp(const UIDevApp());
}

class UIDevApp extends StatelessWidget {
  const UIDevApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.backgroundLightGrey,
        useMaterial3: true,
      ),
      home: const AccountScreen(),
    );
  }
}