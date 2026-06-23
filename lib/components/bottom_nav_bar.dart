import 'package:flutter/material.dart';

class BottomNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const BottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,

      onTap: onTap,

      elevation: 0,

      backgroundColor: Colors.white,

      selectedItemColor: const Color(0xff2E7D32),

      unselectedItemColor: Colors.grey,

      type: BottomNavigationBarType.fixed,

      selectedLabelStyle: const TextStyle(
        fontWeight: FontWeight.w600,
      ),

      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home_rounded),
          label: 'Klasifikasi',
        ),

        BottomNavigationBarItem(
          icon: Icon(Icons.history),
          label: 'Riwayat',
        ),

        // BottomNavigationBarItem(
        //   icon: Icon(Icons.bar_chart_rounded),
        //   label: 'Statistik',
        // ),

        // BottomNavigationBarItem(
        //   icon: Icon(Icons.menu_book_rounded),
        //   label: 'Edukasi',
        // ),
      ],
    );
  }
}