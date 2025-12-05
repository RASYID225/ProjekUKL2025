import 'package:flutter/material.dart';

class MyNavbar extends StatefulWidget {
  MyNavbar(this.page);
  int page;

  @override
  State<MyNavbar> createState() => _MyNavbarState();
}

class _MyNavbarState extends State<MyNavbar> {
  getpage(index) {
    if (index == 0) {
      Navigator.pushReplacementNamed(context, '/Beranda');
    } else if (index == 1) {
      Navigator.pushReplacementNamed(context, '/Linimasa');
    } else if (index == 2) {
      Navigator.pushReplacementNamed(context, '/Profil');
    }
  }

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      backgroundColor: const Color.fromARGB(189, 157, 131, 66),
      selectedItemColor: Theme.of(context).primaryColor,
      unselectedItemColor: Colors.grey.shade400,
      type: BottomNavigationBarType.fixed,
      selectedLabelStyle: TextStyle(fontSize: 12),
      unselectedLabelStyle: TextStyle(fontSize: 12),
      showUnselectedLabels: true,
      currentIndex: widget.page,
      onTap: getpage,
      items: [
        BottomNavigationBarItem(icon: Icon(Icons.home_filled),label: 'Home Page'), // BottomNavigationBarItem4
        BottomNavigationBarItem(icon: Icon(Icons.bookmark_added_outlined), label: 'linimasa'),
        BottomNavigationBarItem(icon: Icon(Icons.person_2_outlined), label: 'Profile'),
      ],
    );
  }
}
