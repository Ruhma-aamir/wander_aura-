import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:wander_aura/screens/favorite.dart';

class PostScreen2 extends StatelessWidget {
  final String title;

  const PostScreen2({Key? key, required this.title}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // Dynamic text color based on theme
    final textColor = isDark ? Colors.white : Colors.black;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(58.0),
        child: AppBar(
          backgroundColor: isDark
              ? const Color.fromARGB(255, 165, 148, 126)
              : const Color(0xFFEAE4CA),
          leading: IconButton(
            icon: const Icon(
              Icons.arrow_back_ios_new_outlined,
              color: Color(0xFF20523B),
            ),
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => FavoritePage()),
              );
            },
          ),
          title: Padding(
            padding: const EdgeInsets.only(top: 3),
            child: Text(
              'Sydney, Australia',
              style: GoogleFonts.playfairDisplay(
                color: Colors.black, // <-- dynamic color
                fontSize: 22,
                fontWeight: FontWeight.w600,
                letterSpacing: 1.5,
              ),
            ),
          ),
          centerTitle: true,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: const Image(
                image: AssetImage("sydney.jpg"),
                fit: BoxFit.cover,
                height: 250,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              "Sydney, Australia is a stunning coastal city that perfectly blends natural beauty with modern architectural wonders. The city’s most iconic landmark, the Sydney Opera House, sits on the edge of Sydney Harbour and dazzles visitors with its unique sail-like design and world-class performances. Just nearby, the magnificent Harbour Bridge adds to the breathtaking skyline and offers unforgettable views for those who walk or climb it.",
              style: TextStyle(
                fontSize: 16,
                height: 1.5,
                color: textColor, // <-- dynamic color
              ),
              textAlign: TextAlign.justify,
            ),
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: const Image(
                image: AssetImage("assets/sydney1.jpg"),
                fit: BoxFit.cover,
                height: 250,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              "Beyond its famous harbour, Sydney is blessed with golden beaches such as Bondi and Manly, where locals and tourists alike enjoy sunbathing, surfing, and swimming in crystal-clear waters. The city’s warm climate supports an active outdoor lifestyle, with coastal walks, beachfront cafes, and scenic parks encouraging people to spend time outside all year round. Sydney also prides itself on its multicultural vibe. You’ll find influences from all around the world in its food, festivals, and friendly communities, making it a truly welcoming and diverse city to explore.",
              style: TextStyle(
                fontSize: 16,
                height: 1.5,
                color: textColor, // <-- dynamic color
              ),
              textAlign: TextAlign.justify,
            ),
          ],
        ),
      ),
    );
  }
}
