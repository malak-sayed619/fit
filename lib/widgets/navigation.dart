import 'package:fitbite/features/home/ui/homescreen.dart';
import 'package:fitbite/features/profile/profilescreen.dart';
import 'package:flutter/material.dart';
import 'package:fitbite/widgets/bottombar.dart';

import 'package:fitbite/features/categories.dart';
import 'package:fitbite/features/fav.dart';

class NavigationScreen extends StatefulWidget {
  const NavigationScreen({super.key});

  @override
  State<NavigationScreen> createState() => _NavigationScreenState();
}

class _NavigationScreenState extends State<NavigationScreen> {
  final PageController _pageController = PageController();

  int currentIndex = 0;

  final List<Widget> pages = const [
    HomeScreen(),
    CategoriesScreen(),
    FavoritesScreen(),
    ProfileScreen(),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _pageController,
        onPageChanged: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        children: pages,
      ),

      bottomNavigationBar: FitBiteBottomBar(
        currentIndex: currentIndex,
        onTap: (index) {
          _pageController.jumpToPage(index);

          setState(() {
            currentIndex = index;
          });
        },
      ),
    );
  }
}
