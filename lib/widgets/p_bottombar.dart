import 'package:flutter/material.dart';

class PBottomBar extends StatelessWidget {
  final String title;
  final String description;

  PBottomBar({
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    // 🌞🌚 Check current theme
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      height: MediaQuery.of(context).size.height / 2,
      padding: EdgeInsets.only(top: 20, left: 10, right: 20),
      decoration: BoxDecoration(
        color: isDark
            ? const Color(0xFF2C2C2C) // 🌚 Dark theme bottom sheet color
            : const Color(0xFFEDF2F6), // 🌞 Light theme bottom sheet color
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(40),
          topRight: Radius.circular(40),
        ),
      ),
      child: ListView(
        children: [
          Padding(
            padding: EdgeInsets.zero,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                // Title + Rating Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 23,
                        fontWeight: FontWeight.w600,
                        color: isDark
                            ? Colors.white
                            : Colors.black, // 👈 Text color
                      ),
                    ),
                    Row(
                      children: const [
                        Icon(
                          Icons.star,
                          color: Colors.amber,
                          size: 25,
                        ),
                        Text(
                          "4.5",
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: 25),

                // Description
                Text(
                  description,
                  style: TextStyle(
                    fontSize: 16,
                    color: isDark
                        ? Colors.white70
                        : Colors.black, // 👈 Adjust text color
                  ),
                  textAlign: TextAlign.justify,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
