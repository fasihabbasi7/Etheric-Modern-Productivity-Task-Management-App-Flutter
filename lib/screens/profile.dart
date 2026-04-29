import 'package:flutter/material.dart';
import '../main.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = MyApp.of(context);

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,

      appBar: AppBar(title: const Text("Settings"), centerTitle: true),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 👤 PROFILE CARD
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: Theme.of(context).cardColor,
              ),
              child: const Row(
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundImage: NetworkImage(
                      "https://i.pravatar.cc/150?img=3",
                    ),
                  ),
                  SizedBox(width: 15),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Fasih",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text("App User"),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              "Preferences",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            // 🌙 DARK MODE
            settingsTile(
              context,
              title: "Dark Mode",
              icon: Icons.dark_mode,
              trailing: Switch(
                value: appState!.isDarkMode,
                onChanged: (val) {
                  appState.toggleTheme();
                },
              ),
            ),

            const SizedBox(height: 10),

            settingsTile(
              context,
              title: "Notifications",
              icon: Icons.notifications,
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            ),

            const SizedBox(height: 25),

            const Text("About", style: TextStyle(fontWeight: FontWeight.bold)),

            const SizedBox(height: 10),

            settingsTile(
              context,
              title: "App Version",
              icon: Icons.info,
              trailing: const Text("1.0.0"),
            ),

            settingsTile(
              context,
              title: "Developer",
              icon: Icons.person,
              trailing: const Text("Fasih"),
            ),
          ],
        ),
      ),
    );
  }

  // 🔧 Reusable Tile
  Widget settingsTile(
    BuildContext context, {
    required String title,
    required IconData icon,
    Widget? trailing,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: Theme.of(context).cardColor,
      ),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF6C63FF)),
          const SizedBox(width: 15),
          Expanded(child: Text(title)),
          if (trailing != null) trailing,
        ],
      ),
    );
  }
}
