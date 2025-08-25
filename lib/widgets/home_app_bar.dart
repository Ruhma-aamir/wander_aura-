import 'package:flutter/material.dart';
import 'package:wander_aura/screens/welcome_screen.dart';

class HomeAppBar extends StatelessWidget {
  final VoidCallback toggleTheme; // theme switch function

  const HomeAppBar({super.key, required this.toggleTheme});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      color: isDark
          ? const Color.fromARGB(255, 180, 161, 138)
          : const Color(0xFFEAE4CA),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // 🔙 Back Button → Welcome Screen
            InkWell(
              onTap: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => WelcomeScreen()),
                );
              },
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  color: const Color.fromARGB(255, 247, 242, 221),
                  boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 6)],
                ),
                child: const Icon(
                  Icons.arrow_back,
                  size: 28,
                  color: Color(0xFF20523B),
                ),
              ),
            ),

            // 📍 Location text
            const Row(
              children: [
                Icon(Icons.location_on, color: Color(0xFF20523B)),
                SizedBox(width: 6),
                Text(
                  "Nottingham, UK",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                    color: Colors.black,
                  ),
                ),
              ],
            ),

            // ⚙ Settings icon → open Drawer
            Builder(
              builder: (context) => InkWell(
                onTap: () {
                  Scaffold.of(context).openEndDrawer(); // ✅ open Drawer
                },
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    color: const Color.fromARGB(255, 247, 242, 221),
                    boxShadow: [
                      BoxShadow(color: Colors.black26, blurRadius: 6)
                    ],
                  ),
                  child: const Icon(
                    Icons.settings,
                    size: 28,
                    color: Color(0xFF20523B),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
