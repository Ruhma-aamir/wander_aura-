import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:wander_aura/screens/favorite.dart';

class PostScreen1 extends StatelessWidget {
  final String title;

  const PostScreen1({Key? key, required this.title}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // Define text color based on theme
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
              'Nottingham, UK',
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
                image: AssetImage("Nottingham1.jpg"),
                fit: BoxFit.cover,
                height: 250,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              "Nottingham is a vibrant city in the East Midlands of England, known for its rich history and cultural charm. The city is famously linked to the legendary tale of Robin Hood, the heroic outlaw who is said to have roamed nearby Sherwood Forest and stood up against tyranny. This folklore gives Nottingham a timeless appeal, attracting visitors from around the world who are eager to explore its medieval roots.",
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
                image: AssetImage("assets/notts.jpg"),
                fit: BoxFit.cover,
                height: 250,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              "One of the city’s most iconic landmarks is the historic Nottingham Castle. Originally built in the Middle Ages, the castle has been transformed into a modern museum and art gallery, offering stunning views over the city and fascinating exhibitions about its past. Walking through the grounds, you can almost imagine the tales of knights and hidden tunnels that make Nottingham come alive. Beyond its history, Nottingham is also home to top universities such as the University of Nottingham and Nottingham Trent University, making it a thriving city full of young talent and innovation.",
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
