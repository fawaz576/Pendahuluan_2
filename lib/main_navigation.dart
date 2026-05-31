import 'package:flutter/material.dart';
import 'welcome_page.dart';
import 'category_page.dart';
import 'detail_page.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => MainNavigationState();
}

// Menghilangkan tanda _ agar bisa diakses oleh WelcomePage dan CategoryPage
class MainNavigationState extends State<MainNavigation> {
  int currentIndex = 0;

  final List<Widget> _pages = [
    const WelcomePage(),
    const CategoryPage(),
    const DetailPage(),
  ];

  void onNavbarTapped(int index) {
    setState(() {
      currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: currentIndex, children: _pages),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: Colors.black12, width: 0.5)),
        ),
        child: BottomNavigationBar(
          currentIndex: currentIndex,
          onTap: onNavbarTapped,
          backgroundColor: const Color(0xFF1C2833),
          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.grey.shade400,
          selectedFontSize: 12,
          unselectedFontSize: 12,
          type: BottomNavigationBarType.fixed,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.book), label: 'Buku'),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Detail'),
          ],
        ),
      ),
    );
  }
}
