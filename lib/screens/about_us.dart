import 'package:flutter/material.dart';
import 'package:wander_aura/screens/home_page.dart'; // Import HomePage
import 'package:google_fonts/google_fonts.dart';

class AboutUsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? Colors.white : Colors.black;
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(58.0),
        child: AppBar(
          backgroundColor: isDark
              ? const Color.fromARGB(
                  255, 180, 161, 138) // Dark theme app bar color
              : const Color(0xFFEAE4CA), // Light theme app bar color
          leading: IconButton(
            icon: const Icon(
              Icons.arrow_back_ios_new_outlined,
              color: Color(0xFF20523B),
            ),
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                    builder: (context) => HomePage(
                          toggleTheme: () {},
                        )),
              );
            },
          ),
          title: Padding(
            padding: const EdgeInsets.only(top: 3),
            child: Text(
              "WanderAura",
              textAlign: TextAlign.center,
              style: GoogleFonts.playfairDisplay(
                color: Colors.black,
                fontSize: 25,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.5,
              ),
            ),
          ),
          centerTitle: true, // This will center the title ), ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: SingleChildScrollView(
            // <– added here
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: double.infinity,
                  height: 300,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage('assets/city1.jpg'),
                      fit: BoxFit.cover,
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                SizedBox(height: 20),
                Text(
                  "About Us",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.playfairDisplay(
                    color: textColor,
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.5,
                  ),
                ),
                SizedBox(height: 20),
                Text(
                  "WanderAura is a simple and aesthetic travel guide app that highlights the beauty and unique aura of some of the world’s most iconic cities. Our goal is to inspire users to explore, learn and fall in love with different cultures — one city at a time.",
                  style: TextStyle(
                    fontSize: 16,
                    color: textColor,
                  ),
                  textAlign: TextAlign.justify,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
