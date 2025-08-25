import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'home_page.dart'; // Make sure this import is correct

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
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
                  ),
                ),
              );
            },
          ),
          title: Padding(
            padding: const EdgeInsets.only(top: 3),
            child: Text(
              'Profile',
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
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: CircleAvatar(
                backgroundImage: AssetImage("assets/city1.jpg"),
                radius: 80,
              ),
            ),
            profileCard("Name", "Ruhma Amir", Icons.person),
            profileCard("Email", "ruhma.amir@example.com", Icons.email),
            profileCard("Phone Number", "+123 456 7890", Icons.phone),
            profileCard("Address", "abc. city", Icons.location_city),
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {},
              child: Text("Edit Profile"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
                shadowColor: Colors.blueAccent,
                elevation: 10,
              ),
            ),
            SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget profileCard(String title, String subtitle, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.0),
        ),
        child: ListTile(
          tileColor: const Color.fromARGB(86, 255, 153, 0),
          title: Text(title),
          subtitle: Text(subtitle),
          leading: Icon(icon),
        ),
      ),
    );
  }
}
