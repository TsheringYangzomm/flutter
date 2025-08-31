import 'package:flutter/material.dart';
import 'package:galleria_app/constant/app_constant.dart';
import 'package:curved_labeled_navigation_bar/curved_navigation_bar.dart';
import 'package:curved_labeled_navigation_bar/curved_navigation_bar_item.dart';
import 'profile_page.dart';
import 'gallery_home.dart';
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _pageIndex = 0;
  final _pages = [
  GalleryHomePage(), // Home tab shows your gallery UI
  Center(child: Text('Search Page', style: headingtextStyle)),
  Center(child: Text('Notification', style: headingtextStyle)),
  ArtistProfilePage(),
];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 26, 20, 20),
      body: _pages[_pageIndex],
      bottomNavigationBar: CurvedNavigationBar(
        backgroundColor: Colors.transparent,
        color: primaryColor,
        items: const [
          CurvedNavigationBarItem(
            child: Icon(Icons.home, color: secondaryColor, size: 30),
            label: 'Home',
          ),
          CurvedNavigationBarItem(
            child: Icon(Icons.search, color: secondaryColor, size: 30),
            label: 'Search',
          ),
          CurvedNavigationBarItem(
            child: Icon(Icons.notifications, color: secondaryColor, size: 30),
            label: 'Notifications',
          ),
          CurvedNavigationBarItem(
            child: Icon(Icons.person, color: secondaryColor, size: 30),
            label: 'Profile',
          ),
        ],
        onTap: (index) {
          setState(() {
            _pageIndex = index;
          });
        },
      ),
    );
  }
}