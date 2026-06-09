import 'package:flutter/material.dart';
import 'dart:math' as math;

class KiblatView extends StatefulWidget {
  const KiblatView({super.key});

  @override
  State<KiblatView> createState() => _KiblatViewState();
}

class _KiblatViewState extends State<KiblatView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F1E6),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D3D3D),
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Arah Kiblat",
          style: TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new,
            color: Colors.white,
            size: 20,
          ),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            "Cianjur, West Java",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF0D3D3D),
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            "Arahkan perangkat ke arah kiblat",
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
          const SizedBox(height: 50),

          Center(
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Background Kompas
                Container(
                  width: 280,
                  height: 280,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                    border: Border.all(
                      color: const Color(0xFFC19A6B).withOpacity(0.3),
                      width: 4,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                ),
                // Gambar Kompas/Pattern
                const Icon(
                  Icons.explore_outlined,
                  size: 180,
                  color: Color(0xFF0D3D3D),
                ),

                // Jarum Kiblat
                Transform.rotate(
                  angle:
                      (295 *
                      (math.pi /
                          180)), // 295 derajat untuk arah kiblat Indonesia
                  child: const Column(
                    children: [
                      Icon(
                        Icons.navigation_rounded,
                        color: Color(0xFFC19A6B),
                        size: 60,
                      ),
                      SizedBox(
                        height: 60,
                      ), // Mengatur posisi jarum di tengah lingkaran
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 50),
          const Text(
            "295°",
            style: TextStyle(
              fontSize: 40,
              fontWeight: FontWeight.w900,
              color: Color(0xFF0D3D3D),
            ),
          ),
          const Text(
            "North West (Barat Laut)",
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
