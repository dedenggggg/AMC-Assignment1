
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool isOpen = false;
  String page = 'Dashboard';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Main Body
          Container(
            width: double.infinity,
            color: Colors.white,
            child: Column(
              children: [
                Container(
                  height: 60,
                  color: Colors.deepPurple,
                  child: Row(
                    children: [
                      const SizedBox(width: 55),
                      const Text(
                        'Flutter Material UI',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                        ),
                      ),
                    ],
                  ),
                ),

                Expanded(
                  child: Center(
                    child: Text(
                      page,
                      style: const TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: Colors.deepPurple,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Sliding Menu
          AnimatedPositioned(
            duration: const Duration(milliseconds: 300),
            left: isOpen ? 0 : -250,
            top: 0,
            bottom: 0,
            child: Container(
              width: 250,
              color: Colors.deepPurple.shade50,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 80),

                  const Padding(
                    padding: EdgeInsets.all(20),
                    child: Text(
                      'NAVIGATION',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.deepPurple,
                      ),
                    ),
                  ),

                  const Divider(color: Colors.deepPurpleAccent),

                  menuButton(Icons.dashboard, 'Dashboard'),
                  menuButton(Icons.person_outline, 'Profile'),
                  menuButton(Icons.settings_outlined, 'Settings'),
                ],
              ),
            ),
          ),

          // Hamburger / Close Button
          Positioned(
            top: 5,
            left: 5,
            child: IconButton(
              icon: Icon(
                isOpen ? Icons.close : Icons.menu,
                color: Colors.white,
                size: 30,
              ),
              onPressed: () {
                setState(() {
                  isOpen = !isOpen;
                });
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget menuButton(IconData icon, String title) {
    return ListTile(
      leading: Icon(icon, color: Colors.deepPurple),
      title: Text(
        title,
        style: const TextStyle(
          color: Colors.deepPurple,
        ),
      ),
      onTap: () {
        setState(() {
          page = title;
          isOpen = false;
        });
      },
    );
  }
}
