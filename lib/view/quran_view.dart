import 'package:flutter/material.dart';
import '../models/surah.dart';
import '../repository/quran_repository.dart';
import 'quran_detail_view.dart';

class QuranView extends StatefulWidget {
  const QuranView({super.key});

  @override
  State<QuranView> createState() => _QuranViewState();
}

class _QuranViewState extends State<QuranView> {
  // Inisialisasi dengan list kosong agar tidak 'undefined'
  List<Surah> allSurah = [];
  List<Surah> filteredSurah = [];
  String searchQuery = "";
  Set<int> favoriteSurahNumbers = {};
  bool isShowingFavorites = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F9F7),
      appBar: AppBar(
        title: Text(isShowingFavorites ? "Surat Favorit" : "Al-Quran",
            style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: const Color(0xFF0D3D3D),
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(isShowingFavorites ? Icons.list : Icons.bookmark_added, color: Colors.white),
            onPressed: () {
              setState(() {
                isShowingFavorites = !isShowingFavorites;
                _runFilter(searchQuery);
              });
            },
          )
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          Container(
            padding: const EdgeInsets.all(15),
            color: const Color(0xFF0D3D3D),
            child: TextField(
              onChanged: (value) => _runFilter(value),
              decoration: InputDecoration(
                hintText: "Cari Surat...",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none),
              ),
            ),
          ),
          
          Expanded(
            child: FutureBuilder<List<Surah>>(
              future: QuranRepository().getDaftarSurah(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting && allSurah.isEmpty) {
                  return const Center(child: CircularProgressIndicator(color: Color(0xFF0D3D3D)));
                }
                
                if (snapshot.hasError) {
                  return const Center(child: Text("Gagal memuat data"));
                }

                if (snapshot.hasData && allSurah.isEmpty) {
                  allSurah = snapshot.data!;
                  filteredSurah = allSurah;
                }

                // Jika data benar-benar kosong
                if (filteredSurah.isEmpty) {
                  return const Center(child: Text("Data tidak ditemukan"));
                }

                return ListView.separated(
                  padding: const EdgeInsets.all(15),
                  itemCount: filteredSurah.length,
                  separatorBuilder: (context, index) => const Divider(height: 1),
                  itemBuilder: (context, index) {
                    final surah = filteredSurah[index];
                    final isFav = favoriteSurahNumbers.contains(surah.nomor);

                    return ListTile(
                      leading: Container(
                        width: 35,
                        height: 35,
                        decoration: BoxDecoration(
                          color: const Color(0xFFD4E2D4),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Center(
                          child: Text("${surah.nomor}",
                              style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF0D3D3D), fontSize: 12)),
                        ),
                      ),
                      title: Text(surah.namaLatin, style: const TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: Text("${surah.tempatTurun} • ${surah.jumlahAyat} Ayat"),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(surah.nama, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF0D3D3D))),
                          IconButton(
                            icon: Icon(isFav ? Icons.bookmark : Icons.bookmark_border, color: isFav ? Colors.teal : Colors.grey),
                            onPressed: () {
                              setState(() {
                                if (isFav) {
                                  favoriteSurahNumbers.remove(surah.nomor);
                                } else {
                                  favoriteSurahNumbers.add(surah.nomor);
                                }
                              });
                            },
                          ),
                        ],
                      ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => QuranDetailView(nomorSurah: surah.nomor, namaSurah: surah.namaLatin),
                          ),
                        );
                      },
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

  void _runFilter(String enteredKeyword) {
    searchQuery = enteredKeyword;
    List<Surah> results = [];
    
    // Pengecekan ekstra agar tidak error 'undefined'
    if (allSurah.isNotEmpty) {
      results = allSurah.where((surah) {
        final matchesName = surah.namaLatin.toLowerCase().contains(enteredKeyword.toLowerCase());
        if (isShowingFavorites) {
          return matchesName && favoriteSurahNumbers.contains(surah.nomor);
        }
        return matchesName;
      }).toList();
    }

    setState(() {
      filteredSurah = results;
    });
  }
}