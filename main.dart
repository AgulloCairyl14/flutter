import 'package:flutter/material.dart';

// Siguraduhin na ang mga files na ito ay nasa tamang folder: lib/screens/
import 'package:my_social_media_app/screens/feed_screen.dart';
import 'package:my_social_media_app/screens/profile_screen.dart';
import 'package:my_social_media_app/screens/reels_screen.dart';
import 'package:my_social_media_app/screens/search_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Social Media App',
      // Dark theme para maging kamukha ng Instagram/TikTok
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: Colors.black,
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: Colors.black,
          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.grey,
          showSelectedLabels: false,
          // Itinatago ang text labels para mas malinis
          showUnselectedLabels: false,
          type: BottomNavigationBarType.fixed,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.black,
          elevation: 0, // Tinatanggal ang shadow sa ilalim ng AppBar
        ),
      ),
      debugShowCheckedModeBanner: false, // Tinatanggal ang "debug" banner
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  // Listahan ng mga pages para sa bawat tab
  static const List<Widget> _widgetOptions = <Widget>[
    FeedScreen(),
    SearchScreen(),
    // Gagamit tayo ng empty placeholder para sa "Add" button dahil hindi ito isang page
    Placeholder(),
    ReelsScreen(),
    ProfileScreen(),
  ];

  void _onItemTapped(int index) {
    // Espesyal na handle para sa "Add" button (index 2)
    if (index == 2) {
      // Dito mo ilalagay ang logic para magbukas ng camera o post creation screen
      print('Add Post Tapped!');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Add Post Action!')),
      );
      return; // Huwag i-update ang state para hindi magbago ang screen
    }
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Ang IndexedStack ay pinapanatili ang state ng bawat page kahit lumipat ka ng tab
      body: IndexedStack(
        index: _selectedIndex,
        children: _widgetOptions,
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Search',
          ),
          BottomNavigationBarItem(
            // Mas malaki at naiibang icon para sa "Add"
            icon: Icon(Icons.add_box_outlined, size: 35),
            label: '', // Walang label
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.video_library_outlined),
            label: 'Reels',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
      ),
    );
  }
}