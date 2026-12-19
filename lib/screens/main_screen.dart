import 'package:flutter/material.dart';
import 'package:homme_nouveau/screens/articles_screen.dart';
import 'package:homme_nouveau/screens/bimensuel_screen.dart';
import 'package:homme_nouveau/screens/bookmarks_screen.dart';
import 'package:homme_nouveau/screens/themes_screen.dart';
import 'package:homme_nouveau/widgets/bottom_navigation.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  MainTab _currentTab = MainTab.articles;

  final _screens = const [
    ArticlesScreen(),
    ThemesScreen(),
    BimensuelScreen(),
    BookmarksScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentTab.index,
        children: _screens,
      ),
      bottomNavigationBar: AppBottomNavigation(
        currentTab: _currentTab,
        onTabSelected: (tab) => setState(() => _currentTab = tab),
      ),
    );
  }
}
