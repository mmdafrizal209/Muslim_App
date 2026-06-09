import 'package:flutter/material.dart';
import 'home_dashboard_view.dart';
import 'quran_view.dart';
import 'doa_view.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  // Fungsi untuk berpindah halaman
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    // List halaman didefinisikan di dalam build agar bisa mengirim fungsi _onItemTapped
    final List<Widget> _pages = [
      HomeDashboardView(onMenuTap: _onItemTapped), // Mengirim fungsi navigasi ke Home
      const QuranView(),          
      const DoaView(), 
      // Halaman Profile untuk Moch Afrizal (SMK Negeri 1 Cianjur)
      const Center(child: Text("Halaman Profile Rizal")),
    ];

    return Scaffold(
      // Body menggunakan IndexedStack agar state halaman tetap terjaga saat pindah tab
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF0D3D3D), // Warna tema premium
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home), 
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.menu_book), 
            label: 'Quran',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.volunteer_activism), 
            label: 'Doa',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person), 
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}