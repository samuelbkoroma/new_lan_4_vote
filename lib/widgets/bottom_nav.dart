import 'package:flutter/material.dart';
import '../screens/screens.dart';

class BottomBar extends StatefulWidget {
  final int selectedIndex; // New parameter to specify the selected index

  const BottomBar({super.key, this.selectedIndex = 0});

  @override
  State<BottomBar> createState() => _BottomBarState();
}

class _BottomBarState extends State<BottomBar> {
  late int _selectedIndex;

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.selectedIndex; // Set initial selected index from the widget parameter
  }

  static const List<Widget> _widgetOptions = <Widget>[
    HomeScreen(),
    Case(),
    Reference(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: _widgetOptions.elementAt(_selectedIndex),
      ),
      bottomNavigationBar: BottomNavigationBar(
        elevation: 0,
        backgroundColor: Colors.white,
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.circle,
              size: 13,
            ),
            label: 'Case',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.local_library),
            label: 'Reference',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: const Color(0xFF153e73),
        unselectedItemColor: const Color(0xFFB3B6BA),
        onTap: _onItemTapped,
      ),
    );
  }
}
