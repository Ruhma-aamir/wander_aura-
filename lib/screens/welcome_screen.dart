import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:wander_aura/screens/home_page.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key}); // ✅ Fixed constructor

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        // color: Theme.of(context).scaffoldBackgroundColor, // ✅ background color
        image: const DecorationImage(
          image: AssetImage("assets/bg0.jpg"),
          fit: BoxFit.cover,
          opacity: 1,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 10),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "WanderAura",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.playfairDisplay(
                    color: Color.fromARGB(255, 255, 232, 201),
                    fontSize: 40,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 1.5,
                  ),
                ),
                const SizedBox(height: 5),
                const Text(
                  "✈️📍🗺️",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Color.fromARGB(255, 255, 232, 201),
                    fontSize: 30,
                  ),
                ),
                const SizedBox(height: 15),
                // const Text(
                //   "Discover the unique aura of the world’s most iconic cities with WanderAura.",
                //   textAlign: TextAlign.center,
                //   style: TextStyle(
                //     color: Color.fromARGB(255, 255, 255, 255),
                //     fontSize: 14,
                //     letterSpacing: 1.2,
                //   ),
                // ),
                const SizedBox(height: 20),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF20523B),
                    foregroundColor: const Color(0xFFD7BD98),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 35,
                      vertical: 15,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => HomePage(
                          toggleTheme: () {}, // aapka toggle function
                        ),
                      ),
                    );
                  },
                  child: const Text(
                    "Let’s Get Started",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                ),
                const SizedBox(height: 80),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
