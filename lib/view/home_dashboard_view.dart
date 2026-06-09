import 'package:flutter/material.dart';
import 'dart:math' as math;
import '../repository/jadwal_repository.dart';
import '../models/jadwal_sholat.dart';
import 'kiblat_view.dart'; // Import ini supaya bisa buka halaman Kiblat

class HomeDashboardView extends StatefulWidget {
  final Function(int)? onMenuTap;
  const HomeDashboardView({super.key, this.onMenuTap});

  @override
  State<HomeDashboardView> createState() => _HomeDashboardViewState();
}

class _HomeDashboardViewState extends State<HomeDashboardView> {
  // Controller untuk fitur auto-scroll ke jadwal sholat
  final ScrollController _scrollController = ScrollController();

  // Fungsi untuk scroll otomatis ke bagian jadwal sholat
  void _scrollToJadwal() {
    _scrollController.animateTo(
      450,
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F1E6),
      body: SingleChildScrollView(
        controller: _scrollController,
        child: Column(
          children: [
            _buildHeaderCard(context),

            const Padding(
              padding: EdgeInsets.only(left: 25, top: 25, bottom: 15),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Quick Menu",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: Color(0xFF0D3D3D),
                  ),
                ),
              ),
            ),

            _buildQuickMenu(),

            const Padding(
              padding: EdgeInsets.only(left: 25, top: 25, bottom: 15),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Jadwal Sholat Hari Ini",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: Color(0xFF0D3D3D),
                  ),
                ),
              ),
            ),

            _buildJadwalList(),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickMenu() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          GestureDetector(
            onTap: () => widget.onMenuTap?.call(1),
            child: _menuIcon(Icons.menu_book_rounded, "Al-Quran"),
          ),
          GestureDetector(
            onTap: () => widget.onMenuTap?.call(2),
            child: _menuIcon(Icons.volunteer_activism_rounded, "Doa Harian"),
          ),
          GestureDetector(
            onTap: () {
              // Navigasi langsung ke file KiblatView yang sudah kita buat
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const KiblatView()),
              );
            },
            child: _menuIcon(Icons.explore_rounded, "Kiblat"),
          ),
          GestureDetector(
            onTap: _scrollToJadwal,
            child: _menuIcon(Icons.access_time_filled_rounded, "Sholat"),
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderCard(BuildContext context) {
    return Stack(
      children: [
        Container(
          height: 180,
          width: double.infinity,
          decoration: const BoxDecoration(
            color: Color(0xFF0D3D3D),
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(45),
              bottomRight: Radius.circular(45),
            ),
          ),
          child: Stack(
            children: [
              const Align(
                alignment: Alignment.topCenter,
                child: Padding(
                  padding: EdgeInsets.only(top: 45),
                  child: Text(
                    "Muslim App",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 40,
                right: 20,
                child: IconButton(
                  icon: const Icon(
                    Icons.settings,
                    color: Colors.white,
                    size: 22,
                  ),
                  onPressed: () => widget.onMenuTap?.call(3),
                ),
              ),
            ],
          ),
        ),

        FutureBuilder<JadwalSholat>(
          future: JadwalRepository().getJadwalCianjur(),
          builder: (context, snapshot) {
            String nextSholat = snapshot.hasData ? "MAGHRIB" : "MAGHRIB";
            String nextTime = snapshot.hasData
                ? snapshot.data!.maghrib
                : "17:42";
            String tanggal = snapshot.hasData
                ? snapshot.data!.tanggal
                : "Jumat, 01/05/2026";

            return Container(
              margin: const EdgeInsets.only(top: 90, left: 20, right: 20),
              width: double.infinity,
              height: 220,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFFE8F2EE), Colors.white],
                ),
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 25,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(30),
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: Opacity(
                        opacity: 0.1,
                        child: CustomPaint(painter: IslamicPatternPainter()),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(22),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Row(
                                    children: [
                                      Icon(
                                        Icons.location_on,
                                        size: 14,
                                        color: Color(0xFFC19A6B),
                                      ),
                                      SizedBox(width: 4),
                                      Text(
                                        "Cianjur",
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 14,
                                          color: Color(0xFF0D3D3D),
                                        ),
                                      ),
                                    ],
                                  ),
                                  Text(
                                    tanggal,
                                    style: const TextStyle(
                                      fontSize: 10,
                                      color: Colors.grey,
                                    ),
                                  ),
                                ],
                              ),
                              const Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    "4:28 PM WIB",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 12,
                                      color: Color(0xFF0D3D3D),
                                    ),
                                  ),
                                  Text(
                                    "Cianjur, West Java",
                                    style: TextStyle(
                                      fontSize: 9,
                                      color: Colors.grey,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const Spacer(),
                          const Text(
                            "Waktu Selanjutnya:",
                            style: TextStyle(fontSize: 11, color: Colors.grey),
                          ),
                          const SizedBox(height: 4),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(
                                Icons.mosque,
                                color: Color(0xFFC19A6B),
                                size: 20,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                nextSholat,
                                style: const TextStyle(
                                  fontSize: 26,
                                  fontWeight: FontWeight.w900,
                                  color: Color(0xFF0D3D3D),
                                  letterSpacing: 1.2,
                                ),
                              ),
                            ],
                          ),
                          Text(
                            nextTime,
                            style: const TextStyle(
                              fontSize: 58,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF0D3D3D),
                              height: 1.0,
                            ),
                          ),
                          const Text(
                            "± 1 Jam 30 Menit lagi",
                            style: TextStyle(
                              fontSize: 10,
                              color: Colors.grey,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const Spacer(),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _menuIcon(IconData icon, String label) {
    return Column(
      children: [
        Container(
          width: 65,
          height: 65,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(
              color: const Color(0xFFC19A6B).withOpacity(0.3),
              width: 1.0,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.04),
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Icon(icon, color: const Color(0xFF0D3D3D), size: 28),
        ),
        const SizedBox(height: 10),
        Text(
          label,
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.bold,
            color: Color(0xFF0D3D3D),
          ),
        ),
      ],
    );
  }

  Widget _buildJadwalList() {
    return FutureBuilder<JadwalSholat>(
      future: JadwalRepository().getJadwalCianjur(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) return const SizedBox();
        final j = snapshot.data!;
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              _itemJadwal(
                Icons.wb_twilight,
                "Imsak",
                j.imsak,
                false,
                Colors.orange,
              ),
              _itemJadwal(Icons.wb_sunny, "Subuh", j.subuh, false, Colors.blue),
              _itemJadwal(
                Icons.wb_sunny_rounded,
                "Dzuhur",
                j.dzuhur,
                false,
                Colors.amber,
              ),
              _itemJadwal(
                Icons.wb_cloudy_rounded,
                "Ashar",
                j.ashar,
                false,
                Colors.brown,
              ),
              _itemJadwal(
                Icons.wb_twilight_rounded,
                "Maghrib",
                j.maghrib,
                true,
                const Color(0xFF0D3D3D),
              ),
              _itemJadwal(
                Icons.nightlight_round,
                "Isya",
                j.isya,
                false,
                Colors.indigo,
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _itemJadwal(
    IconData icon,
    String nama,
    String waktu,
    bool isNow,
    Color iconColor,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: isNow ? const Color(0xFFE8F3E8) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20),
        leading: Icon(icon, color: iconColor, size: 22),
        title: Text(
          nama,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 14,
            color: Color(0xFF0D3D3D),
          ),
        ),
        trailing: Text(
          waktu,
          style: const TextStyle(
            fontWeight: FontWeight.w900,
            fontSize: 16,
            color: Color(0xFF0D3D3D),
          ),
        ),
      ),
    );
  }
}

class IslamicPatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    var paint = Paint()
      ..color = const Color(0xFF0D3D3D).withOpacity(0.2)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0;

    double centerX = size.width * 0.85;
    double centerY = size.height * 0.5;
    double radius = 80;

    for (int i = 0; i < 8; i++) {
      double angle = i * math.pi / 4;
      canvas.drawCircle(
        Offset(centerX + math.cos(angle) * 30, centerY + math.sin(angle) * 30),
        radius,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
