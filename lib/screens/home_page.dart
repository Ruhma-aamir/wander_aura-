import 'package:flutter/material.dart';
import 'package:wander_aura/main.dart';
import 'package:wander_aura/widgets/home_app_bar.dart';
import 'package:wander_aura/widgets/home_bottom_bar.dart';
import 'package:wander_aura/screens/profile.dart';
import 'package:wander_aura/widgets/post_home_img.dart';

class HomePage extends StatelessWidget {
  final VoidCallback toggleTheme;

  HomePage({super.key, required this.toggleTheme});

  final List<String> category = [
    "Best places",
    "Most visited",
    "Favorites",
    "New added",
    "Hotels",
    "Restaurant",
  ];

  final List<String> cityNames = [
    "Nottingham, UK",
    "Sydney, Australia",
    "Rome, Italy",
    "Istanbul, Turkey",
    "Tokyo, Japan",
    "Paris, France",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(70),
        child: HomeAppBar(toggleTheme: toggleTheme),
      ),

      // ✅ Drawer added
      endDrawer: Drawer(
        child: Container(
          color: const Color(0xFFD3BB9E), // 🔹 Drawer ka background color
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              const DrawerHeader(
                decoration: BoxDecoration(
                  color: Color(0xFFEAE4CA), // 🔹 Sirf header ka color
                ),
                child: Text(
                  "Settings",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              ListTile(
                leading: const Icon(Icons.person, color: Color(0xFF20523B)),
                title: const Text("Profile"),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const ProfilePage()),
                  );
                },
              ),
              ListTile(
                leading:
                    const Icon(Icons.brightness_6, color: Color(0xFF20523B)),
                title: const Text("Switch Theme"),
                onTap: () {
                  // yahan toggle theme ka function call karna hai
                  final appState =
                      context.findAncestorStateOfType<MyAppState>();
                  appState?.changeTheme(
                    Theme.of(context).brightness == Brightness.dark
                        ? ThemeMode.light
                        : ThemeMode.dark,
                  );
                },
              ),
            ],
          ),
        ),
      ),

      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 20),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 200,
                        child: ListView.builder(
                          itemCount: cityNames.length,
                          scrollDirection: Axis.horizontal,
                          shrinkWrap: true,
                          itemBuilder: (BuildContext context, int index) {
                            return InkWell(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => P_home(
                                      image: "assets/city${index + 1}.jpg",
                                      title: cityNames[index],
                                      description:
                                          "${cityNames[index]} is a place of breathtaking beauty and rich cultural heritage, this destination captivates visitors with its stunning landscapes, vibrant traditions, and welcoming atmosphere. From its historic landmarks and artistic treasures to its lively streets and flavorful cuisine, every corner tells a story of its unique identity. The blend of natural splendor and human creativity creates an unforgettable experience, inviting exploration and celebration of its timeless charm.",
                                    ),
                                  ),
                                );
                              },
                              child: Container(
                                width: 160,
                                padding: EdgeInsets.all(20),
                                margin: EdgeInsets.only(left: 15),
                                decoration: BoxDecoration(
                                  color: Colors.black,
                                  borderRadius: BorderRadius.circular(15),
                                  image: DecorationImage(
                                    image: AssetImage(
                                      "assets/city${index + 1}.jpg",
                                    ),
                                    fit: BoxFit.cover,
                                    opacity: 0.9,
                                  ),
                                ),
                                child: Column(
                                  children: [
                                    Container(
                                      alignment: Alignment.topRight,
                                      child: Icon(
                                        Icons.bookmark_border_outlined,
                                        color: Colors.white,
                                        size: 30,
                                      ),
                                    ),
                                    Spacer(),
                                    Container(
                                      alignment: Alignment.bottomLeft,
                                      child: Text(
                                        cityNames[index],
                                        style: TextStyle(
                                          fontWeight: FontWeight.w600,
                                          fontSize: 18,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Padding(
                    padding: EdgeInsets.all(8),
                    child: Row(
                      children: [
                        for (int i = 0; i < category.length; i++)
                          Container(
                            margin: EdgeInsets.symmetric(horizontal: 10),
                            padding: EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(10),
                              boxShadow: [
                                BoxShadow(color: Colors.black, blurRadius: 4),
                              ],
                            ),
                            child: Text(
                              category[i],
                              style: TextStyle(
                                fontWeight: FontWeight.w500,
                                fontSize: 15,
                                color: Colors.black,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 10),
                ListView.builder(
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: cityNames.length,
                  shrinkWrap: true,
                  itemBuilder: (BuildContext context, int index) {
                    return Padding(
                      padding: EdgeInsets.all(15),
                      child: Column(
                        children: [
                          InkWell(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => P_home(
                                    image: "assets/city${index + 1}.jpg",
                                    title: cityNames[index],
                                    description:
                                        "${cityNames[index]} is a place of breathtaking beauty and rich cultural heritage, this destination captivates visitors with its stunning landscapes, vibrant traditions, and welcoming atmosphere. From its historic landmarks and artistic treasures to its lively streets and flavorful cuisine, every corner tells a story of its unique identity. The blend of natural splendor and human creativity creates an unforgettable experience, inviting exploration and celebration of its timeless charm.",
                                  ),
                                ),
                              );
                            },
                            child: Container(
                              height: 300,
                              decoration: BoxDecoration(
                                color: Colors.black,
                                borderRadius: BorderRadius.circular(15),
                                image: DecorationImage(
                                  image: AssetImage(
                                    "assets/city${index + 1}.jpg",
                                  ),
                                  fit: BoxFit.cover,
                                  opacity: 0.9,
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(top: 10),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  cityNames[index],
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                Icon(Icons.more_vert, size: 30),
                              ],
                            ),
                          ),
                          SizedBox(height: 5),
                          Row(
                            children: [
                              Icon(Icons.star, size: 20, color: Colors.amber),
                              Text(
                                "4.5",
                                style: TextStyle(fontWeight: FontWeight.w500),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: HomeBottomBar(),
    );
  }
}
