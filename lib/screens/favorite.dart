import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:wander_aura/screens/home_page.dart';
import 'package:wander_aura/screens/post_screen.dart';
import 'package:wander_aura/screens/post_screen2.dart';
import 'package:wander_aura/screens/post_screen3.dart';

class FavoritePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Check if dark mode is active
    final isDark = Theme.of(context).brightness == Brightness.dark;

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
              'Favorite',
              style: GoogleFonts.playfairDisplay(
                color: Colors.black,
                fontSize: 25,
                fontWeight: FontWeight.w600,
                letterSpacing: 1.5,
              ),
            ),
          ),
          centerTitle: true,
          actions: const [
            Padding(
              padding: EdgeInsets.only(top: 25, right: 10),
              child: Icon(
                Icons.favorite,
                color: Color(0xFF20523B),
                size: 28,
              ),
            ),
          ],
        ),
      ),
      body: Padding(
        padding: EdgeInsets.only(top: 60, right: 16, left: 16),
        child: ListView(
          children: [
            // ListTile 1
            ListTile(
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(
                  'assets/city1.jpg', // Replace with your image path
                  width: 60,
                  height: 60,
                  fit: BoxFit.cover,
                ),
              ),
              title: Text(
                'Nottingham, UK',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              trailing: Icon(
                Icons.favorite_border,
                color: Color(0xFF20523B),
                size: 30,
              ),
              onTap: () {
                // Navigation logic to the next page can be added here
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => PostScreen1(
                            title: '',
                          )),
                );
              },
            ),
            Divider(),
            SizedBox(height: 20),
            // ListTile 2
            ListTile(
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(
                  'assets/city2.jpg', // Replace with your image path
                  width: 60,
                  height: 60,
                  fit: BoxFit.cover,
                ),
              ),
              title: Text(
                'Sydney, Australia',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              trailing: Icon(
                Icons.favorite_border,
                color: Color(0xFF20523B),
                size: 30,
              ),
              onTap: () {
                // Navigation logic to the next page can be added here
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => PostScreen2(
                            title: '',
                          )),
                );
              },
            ),
            Divider(),
            SizedBox(height: 20),
            // ListTile 3
            ListTile(
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(
                  'assets/city3.jpg', // Replace with your image path
                  width: 60,
                  height: 60,
                  fit: BoxFit.cover,
                ),
              ),
              title: Text(
                'Rome, Italy',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              trailing: Icon(
                Icons.favorite_border,
                color: Color(0xFF20523B),
                size: 30,
              ),
              onTap: () {
                // Navigation logic to the next page can be added here
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => PostScreen3(
                            title: '',
                          )),
                );
              },
            ),
          ],
        ),
      ),
      // Customized Bottom Navigation Bar
    );
  }
}
