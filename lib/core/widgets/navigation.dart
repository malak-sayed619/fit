import 'package:fitbite/features/home/presentation/screens/home_screen.dart';
import 'package:fitbite/features/profile/presentation/screens/profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:fitbite/core/widgets/bottombar.dart';
import 'package:fitbite/features/categories/presentation/screens/categories_screen.dart';
import 'package:fitbite/features/favorites/presentation/screens/favorites_screen.dart';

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
