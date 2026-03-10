import 'package:flutter/material.dart';
import 'package:my_social_media_app/screens/feed_screen.dart';
import 'package:my_social_media_app/screens/profile_screen.dart';
import 'package:my_social_media_app/screens/reels_screen.dart';
import 'package:my_social_media_app/screens/search_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  // List of the main pages for navigation
  static const List<Widget> _widgetOptions = <Widget>[
    FeedScreen(),
    SearchScreen(),
    Placeholder(), // Placeholder for the "add post" action
    ReelsScreen(),
    ProfileScreen(),
  ];

  void _onItemTapped(int index) {
    // Handle the "add post" button tap, which won't change the screen
    if (index == 2) {
      // In a real app, you would open a camera or a post creation screen
      print('Add Post Tapped!');
      // Example: Show a snackbar
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Add Post Action Triggered!')),
      );
      return;
    }
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // The body will display the page corresponding to the selected tab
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
            icon: Icon(Icons.add_box_outlined, size: 35),
            label: '', // No label for the add button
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
        // Using `type: BottomNavigationBarType.fixed` is important with a dark theme
        // to ensure the background color is respected.
        type: BottomNavigationBarType.fixed,
      ),
    );
  }
}
