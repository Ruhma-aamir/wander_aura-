import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:wander_aura/screens/about_us.dart';
import 'package:wander_aura/screens/favorite.dart';
import 'package:wander_aura/screens/home_page.dart';
import 'package:wander_aura/screens/settings.dart';

class HomeBottomBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return CurvedNavigationBar(
      backgroundColor: Colors.transparent,
      color: isDark
          ? const Color.fromARGB(255, 180, 161, 138)
          : const Color(0xFFEAE4CA), // 👈 Always same background
      index: 2,
      items: [
        GestureDetector(
          onTap: () {},
          child: const Icon(
            Icons.person,
            size: 30,
            color: Colors.black, // 👈 force black
          ),
        ),
        GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => FavoritePage()),
            );
          },
          child: const Icon(
            Icons.favorite,
            size: 30,
            color: Colors.black, // 👈 force black
          ),
        ),
        GestureDetector(
          onTap: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                  builder: (context) => HomePage(
                        toggleTheme: () {},
                      )),
            );
          },
          child: const Icon(
            Icons.home,
            size: 30,
            color: Color(0xFF20523B), // 👈 keep green for active
          ),
        ),
        GestureDetector(
          onTap: () {},
          child: const Icon(
            Icons.settings,
            size: 30,
            color: Colors.black, // 👈 force black
          ),
        ),
        GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => AboutUsPage()),
            );
          },
          child: const Icon(
            Icons.info,
            size: 30,
            color: Colors.black, // 👈 force black
          ),
        ),
      ],
    );
  }
}
