import 'package:flutter/material.dart';
import 'package:wander_aura/main.dart'; // ⬅️ Needed to access MyAppState

class SettingsPage extends StatefulWidget {
  const SettingsPage({Key? key}) : super(key: key);

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool isDark = false; // default theme state

  void _changeTheme(BuildContext context, ThemeMode themeMode) {
    final appState = context.findAncestorStateOfType<MyAppState>();
    if (appState != null) {
      appState.changeTheme(themeMode);
    } else {
      debugPrint('MyAppState not found in the ancestor tree.');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 🔹 Baaki page ka background color
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text(
          "Settings",
          style: TextStyle(color: Colors.black), // text ka color black
        ),
        backgroundColor: const Color(0xFFEAE4CA), // 🔹 AppBar ka color
        iconTheme: const IconThemeData(color: Colors.black), // back icon black
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: const [
            DrawerHeader(
              decoration: BoxDecoration(
                color: Color(0xFFEAE4CA), // Drawer header ka color
              ),
              child: Text(
                "Settings",
                style: TextStyle(color: Colors.black, fontSize: 24),
              ),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          SwitchListTile(
            secondary: const Icon(Icons.color_lens),
            title: const Text("Color Switch"),
            value: isDark,
            onChanged: (value) {
              setState(() => isDark = value);
              _changeTheme(context, value ? ThemeMode.dark : ThemeMode.light);
            },
          ),
          const Expanded(
            child: Center(
              child: Text(
                "Open the drawer and use the Color Switch to change theme.",
                style: TextStyle(fontSize: 16),
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
