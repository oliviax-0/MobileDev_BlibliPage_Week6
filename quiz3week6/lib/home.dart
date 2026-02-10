import 'package:flutter/material.dart';
import 'akun.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;

  // List of pages to be displayed
  final List<Widget> _pages = [
    const Center(child: Text('Beranda')),
    const Center(child: Text('Blibli Bonus')),
    const Center(child: Text('Bag')),
    const Center(child: Text('Daftar Pesanan')),
    const AccountPage(), // Your AccountPage is now here
  ];

  void _onNavTap(int index) {
    setState(() => _currentIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    // Use a specific AppBar for the Account page or a general one
    final appBar = _currentIndex == 4
        ? null // No AppBar for AccountPage
        : AppBar(title: const Text('Home', style: TextStyle(color: Color.fromARGB(255, 241, 239, 239))), backgroundColor: const Color.fromARGB(255, 110, 4, 4), elevation: 1, iconTheme: const IconThemeData(color: Colors.red));

    return Scaffold(
      appBar: appBar,
      // Display the page from the list based on the current index
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _currentIndex,
        selectedItemColor: const Color(0xFF0D6EFD),
        unselectedItemColor: Colors.grey,
        selectedFontSize: 12,
        unselectedFontSize: 12,
        onTap: _onNavTap,
        items: [
          const BottomNavigationBarItem(
            icon: Icon(Icons.home_filled),
            label: 'Beranda',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.card_giftcard),
            label: 'Blibli Bonus',
          ),
          BottomNavigationBarItem(
            icon: Stack(
              clipBehavior: Clip.none,
              children: [
                const Icon(Icons.shopping_bag_outlined),
                Positioned(
                  right: -2,
                  top: -4,
                  child: Container(
                    width: 16,
                    height: 16,
                    alignment: Alignment.center,
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    child: const Text(
                      '0',
                      style: TextStyle(fontSize: 10, color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
            label: 'Bag',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.receipt_long),
            label: 'Daftar pesanan',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Akun',
          ),
        ],
      ),
    );
  }
}
