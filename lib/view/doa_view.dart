import 'package:flutter/material.dart';

class DoaView extends StatefulWidget {
  const DoaView({super.key});

  @override
  State<DoaView> createState() => _DoaViewState();
}

class _DoaViewState extends State<DoaView> {
  // 1. Daftar Doa Lengkap
  final List<Map<String, String>> allDoa = [
    {"judul": "Doa Sebelum Makan", "arab": "اَللّٰهُمَّ بَارِكْ لَنَا فِيْمَا رَزَقْتَنَا وَقِنَا عَذَابَ النَّارِ"},
    {"judul": "Doa Sesudah Makan", "arab": "اَلْحَمْدُ ِللهِ الَّذِىْ اَطْعَمَنَا وَسَقَانَا وَجَعَلَنَا مُسْلِمِيْنَ"},
    {"judul": "Doa Bangun Tidur", "arab": "اَلْحَمْدُ لِلّٰهِ الَّذِىْ اَحْيَانَا بَعْدَمَا اَمَاتَنَا وَاِلَيْهِ النُّشُوْرُ"},
    {"judul": "Doa Sebelum Tidur", "arab": "بِاسْمِكَ اللّٰهُمَّ اَحْيَا وَاَمُوْتُ"},
    {"judul": "Doa Masuk Masjid", "arab": "اللَّهُمَّ افْتَحْ لِي أَبْوَابَ رَحْمَتِكَ"},
    {"judul": "Doa Keluar Masjid", "arab": "اللَّهُمَّ إِنِّي أَسْأَلُكَ مِنْ فَضْلِكَ"},
    {"judul": "Doa Keluar Rumah", "arab": "بِسْمِ اللهِ تَوَكَّلْتُ عَلَى اللهِ لاَحَوْلَ وَلاَقُوَّةَ اِلاَّ بِاللهِ"},
    {"judul": "Doa Kedua Orang Tua", "arab": "رَبَّ اغْفِرْ لِيْ وَلِوَالِدَيَّ وَارْحَمْهُمَا كَمَا رَبَّيَانِيْ صَغِيْرًا"},
    {"judul": "Doa Sapu Jagad", "arab": "رَبَّنَا آتِنَا فِي الدُّنْيَا حَسَنَةً وَفِي الآخِرَةِ حَسَنَةً وَقِنَا عَذَابَ النَّارِ"},
    {"judul": "Doa Masuk Kamar Mandi", "arab": "اللَّهُمَّ إِنِّي أَعُوذُ بِكَ مِنَ الْخُبُثِ وَالْخَبَائِثِ"},
    {"judul": "Doa Keluar Kamar Mandi", "arab": "غُفْرَانَكَ الْحَمْدُ ِللهِ الَّذِىْ اَذْهَبَ عَنّى اْلاَذَى وَعَافَانِى"},
  ];

  List<Map<String, String>> filteredDoa = [];
  Set<String> savedDoaTitles = {}; 
  bool isShowingFavorites = false;

  @override
  void initState() {
    super.initState();
    filteredDoa = allDoa;
  }

  void _filterDoa(String query) {
    setState(() {
      isShowingFavorites = false;
      filteredDoa = allDoa
          .where((doa) => doa['judul']!.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  void _toggleFavorite(String title) {
    setState(() {
      if (savedDoaTitles.contains(title)) {
        savedDoaTitles.remove(title);
      } else {
        savedDoaTitles.add(title);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F9F7),
      appBar: AppBar(
        title: const Text("Doa Harian", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: const Color(0xFF0D3D3D),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.bookmark_added, color: Colors.white),
            onPressed: () {
              setState(() {
                isShowingFavorites = !isShowingFavorites;
                filteredDoa = isShowingFavorites 
                    ? allDoa.where((doa) => savedDoaTitles.contains(doa['judul'])).toList()
                    : allDoa;
              });
            },
          )
        ],
      ),
      body: Column(
        children: [
          // Search Bar ala Quran
          Container(
            padding: const EdgeInsets.all(15),
            color: const Color(0xFF0D3D3D),
            child: TextField(
              onChanged: (value) => _filterDoa(value),
              decoration: InputDecoration(
                hintText: "Cari doa...",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none),
              ),
            ),
          ),
          
          // List Doa yang gayanya sama dengan Quran
          Expanded(
            child: filteredDoa.isEmpty 
              ? const Center(child: Text("Tidak ada doa ditemukan"))
              : ListView.separated(
                  padding: const EdgeInsets.all(15),
                  itemCount: filteredDoa.length,
                  separatorBuilder: (context, index) => const Divider(height: 1),
                  itemBuilder: (context, index) {
                    final doa = filteredDoa[index];
                    final isSaved = savedDoaTitles.contains(doa['judul']);

                    return ListTile(
                      contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      leading: Container(
                        width: 35,
                        height: 35,
                        decoration: BoxDecoration(
                          color: const Color(0xFFD4E2D4),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(Icons.volunteer_activism, size: 18, color: Color(0xFF0D3D3D)),
                      ),
                      title: Text(doa['judul']!, style: const TextStyle(fontWeight: FontWeight.bold)),
                      trailing: IconButton(
                        icon: Icon(
                          isSaved ? Icons.bookmark : Icons.bookmark_border,
                          color: isSaved ? Colors.teal : Colors.grey,
                        ),
                        onPressed: () => _toggleFavorite(doa['judul']!),
                      ),
                      onTap: () {
                        // Munculkan Pop-up detail doa
                        showDialog(
                          context: context,
                          builder: (context) => AlertDialog(
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                            title: Text(doa['judul']!, style: const TextStyle(fontWeight: FontWeight.bold)),
                            content: Text(
                              doa['arab']!,
                              textAlign: TextAlign.right,
                              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, height: 1.8),
                            ),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: const Text("Tutup", style: TextStyle(color: Color(0xFF0D3D3D))),
                              )
                            ],
                          ),
                        );
                      },
                    );
                  },
                ),
          ),
        ],
      ),
    );
  }
}