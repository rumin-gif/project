import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("HomePage"),
        backgroundColor: const Color.fromRGBO(255, 161, 161, 1),
        foregroundColor: const Color.fromARGB(255, 255, 255, 255),
            leading: Icon(Icons.home, color: const Color.fromARGB(255, 241, 240, 237)),                  

        actions:[

          Builder(
            builder: (context) => IconButton(
              icon: const Icon(Icons.menu),
              onPressed: () {
                Scaffold.of(context).openEndDrawer();
              },
            ),
          ),
        ],
      ),

      body: const Center(
        child: Text(
          "Hello 63E",
          style: TextStyle(fontSize: 24, color: Colors.cyan),
        ),
      ),

      // ✅ ONLY ONE END DRAWER (RIGHT SIDE MENU)
      endDrawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: const [
            DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.blueGrey,
              ),
              child: Text(
                "63E Menu",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                ),
              ),
            ),

            ListTile(
              leading: Icon(Icons.home),
              title: Text("HomePage"),
            ),

            ListTile(
              leading: Icon(Icons.settings),
              title: Text("Settings"),
            ),

            ListTile(
              leading: Icon(Icons.notifications),
              title: Text("Notice"),
            ),

            ListTile(
              leading: Icon(Icons.calendar_today),
              title: Text("Routine"),
            ),

            ListTile(
              leading: Icon(Icons.person),
              title: Text("Profile"),
            ),
          ],
        ),
      ),
    );
  }
}