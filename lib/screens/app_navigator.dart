import 'package:flutter/material.dart';
import 'package:travel_app/screens/discover_screen.dart';
import 'package:travel_app/screens/favorites_screen.dart';
import 'package:travel_app/screens/home_screen.dart';
import 'package:travel_app/screens/profile_screen.dart';

class AppNavigator extends StatefulWidget {
  const AppNavigator({super.key});

  @override
  State<AppNavigator> createState() => _AppNavigatorState();
}

class _AppNavigatorState extends State<AppNavigator> {
  int selectedIndex = 0;
  final List<Widget> screens = [
    HomeScreen(),
    DiscoverScreen(),
    FavoritesScreen(),
    ProfileScreen(),
  ];

  void onItemTapped(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  Widget buildCustomIcon(IconData icon, int index) {
    bool isSelected = selectedIndex == index;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon),
        Container(
          width: 4.0,
          height: 4.0,
          margin: const EdgeInsets.only(top: 3.0),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isSelected ? const Color(0xff231212) : Colors.transparent,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.white,
        body: screens[selectedIndex],
        bottomNavigationBar: Container(
          padding: const EdgeInsets.only(top: 8.0),
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                spreadRadius: 1,
                blurRadius: 10,
              ),
            ],
          ),
          child: BottomNavigationBar(
            items: <BottomNavigationBarItem>[
              BottomNavigationBarItem(
                icon: buildCustomIcon(Icons.home_filled, 0),
                label: 'Home',
              ),
              BottomNavigationBarItem(
                icon: buildCustomIcon(Icons.search, 1),
                label: 'Discover',
              ),
              BottomNavigationBarItem(
                icon: buildCustomIcon(Icons.favorite_border, 2),
                label: 'Favorites',
              ),
              BottomNavigationBarItem(
                icon: buildCustomIcon(Icons.person_outline, 3),
                label: 'Profile',
              ),
            ],
            currentIndex: selectedIndex,
            onTap: onItemTapped,
            type: BottomNavigationBarType.fixed,
            backgroundColor: Colors.transparent,
            elevation: 0,
            selectedItemColor: const Color(0xff231212),
            unselectedItemColor: Colors.grey,
            selectedLabelStyle:
                const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
          ),
        ),
      ),
    );
  }
}
