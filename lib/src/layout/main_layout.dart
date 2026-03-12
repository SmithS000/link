import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:link/src/provider/nav_provider.dart';
import 'package:link/src/screens/discover/discover.dart';
import 'package:link/src/screens/home/home_page.dart';
import 'package:link/src/screens/my_event/my_events.dart';
import 'package:link/src/screens/profile/profile_page.dart';
import 'package:provider/provider.dart';

class MainLayout extends StatelessWidget {
  const MainLayout({super.key});

  List<Widget> get _pages => [
    HomePage(),
    Discover(),
    MyEvents(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final navProvider = context.watch<NavProvider>();

    return Stack(
      children: [
        IndexedStack(index: navProvider.currentIndex, children: _pages),

        if (MediaQuery.of(context).viewInsets.bottom == 0)
          Positioned(
            bottom: 20,
            left: 0,
            right: 0,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 20, left: 12, right: 12),
              child: Container(
                width: size.width,
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: GNav(
                  selectedIndex: navProvider.currentIndex,
                  mainAxisAlignment: MainAxisAlignment.center,
                  haptic: true,
                  color: Colors.grey,
                  activeColor: Colors.white,
                  backgroundColor: Colors.black,
                  tabBackgroundColor: Colors.grey.shade900,
                  tabBorderRadius: 15,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 8,
                  ),
                  gap: 12,

                  tabs: const [
                    GButton(icon: Icons.home, text: 'Home'),
                    GButton(icon: Icons.search_rounded, text: 'discover'),
                    GButton(icon: Icons.favorite_border_sharp, text: ''),
                    GButton(icon: Icons.settings, text: 'Settings'),
                  ],
                  onTabChange: navProvider.setIndex,
                ),
              ),
            ),
          ),
      ],
    );
  }
}
