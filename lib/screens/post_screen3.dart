import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:wander_aura/screens/favorite.dart';

class PostScreen3 extends StatelessWidget {
  final String title;

  const PostScreen3({Key? key, required this.title}) : super(key: key);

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
              'Rome, Italy',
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
                image: AssetImage("rome1.jpg"),
                fit: BoxFit.cover,
                height: 250,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              "Rome, Italy, often called the “Eternal City,” is a place where history and culture come alive at every corner. Walking through Rome feels like stepping back in time, with iconic landmarks such as the Colosseum and the Roman Forum showcasing the grandeur of ancient Roman architecture. These ruins tell stories of gladiators, emperors, and the empire that once shaped much of the world.",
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
                image: AssetImage("assets/rome2.jpg"),
                fit: BoxFit.cover,
                height: 250,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              "At the heart of the city lies Vatican City, the spiritual center of the Catholic Church and home to St. Peter’s Basilica and the Sistine Chapel, where Michelangelo’s breathtaking ceiling continues to inspire millions of visitors each year. Rome’s charm also lies in its rich cultural and religious history, woven into its streets, piazzas, and countless churches. From enjoying authentic Italian cuisine to exploring timeless works of art, Rome offers a unique blend of spirituality, history, and beauty that makes it one of the world’s most unforgettable destinations.",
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
