import 'package:flutter/material.dart';

import 'chat_screen.dart';
import 'home_screen.dart';
import 'map_screen.dart';
import 'profile_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() =>
      _MainScreenState();
}

class _MainScreenState
    extends State<MainScreen> {

  int currentIndex = 0;

  final screens = [

    const HomeScreen(),
    const MapScreen(),
    const ChatScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.black,

      body: screens[currentIndex],

      bottomNavigationBar: Container(
        margin: const EdgeInsets.all(20),
        padding: const EdgeInsets.symmetric(
          vertical: 10,
        ),

        decoration: BoxDecoration(
          color: Colors.white12,

          borderRadius:
              BorderRadius.circular(40),
        ),

        child: Row(
          mainAxisAlignment:
              MainAxisAlignment.spaceAround,

          children: [

            navItem(Icons.home, 0),
            navItem(Icons.map, 1),
            navItem(Icons.smart_toy, 2),
            navItem(Icons.person, 3),
          ],
        ),
      ),
    );
  }

  Widget navItem(
      IconData icon,
      int index) {

    bool active = currentIndex == index;

    return GestureDetector(

      onTap: () {

        setState(() {

          currentIndex = index;
        });
      },

      child: Container(
        padding: const EdgeInsets.all(15),

        decoration: BoxDecoration(
          color: active
              ? Colors.limeAccent
              : Colors.transparent,

          shape: BoxShape.circle,
        ),

        child: Icon(
          icon,

          color: active
              ? Colors.black
              : Colors.white,
        ),
      ),
    );
  }
}