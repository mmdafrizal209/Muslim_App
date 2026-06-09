import 'package:flutter/material.dart';
import '../models/ayat.dart';
import '../repository/quran_repository.dart';

class QuranDetailView extends StatelessWidget {
  final int nomorSurah;
  final String namaSurah;

  const QuranDetailView({super.key, required this.nomorSurah, required this.namaSurah});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F9F7),
      appBar: AppBar(
        title: Text(namaSurah, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: const Color(0xFF0D3D3D),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: FutureBuilder<List<Ayat>>(
        future: QuranRepository().getDetailSurah(nomorSurah),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator(color: Color(0xFF0D3D3D)));
          } else if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          }

          final listAyat = snapshot.data!;
          return ListView.builder(
            padding: const EdgeInsets.all(15),
            itemCount: listAyat.length,
            itemBuilder: (context, index) {
              final ayat = listAyat[index];
              return Container(
                padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
                decoration: BoxDecoration(
                  // Memberi warna selang-seling agar tidak pusing membacanya
                  color: index % 2 == 0 ? Colors.white : Colors.transparent,
                  border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Nomor dan Teks Arab
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CircleAvatar(
                          radius: 14,
                          backgroundColor: const Color(0xFF0D3D3D),
                          child: Text("${ayat.nomorAyat}", 
                            style: const TextStyle(fontSize: 10, color: Colors.white)),
                        ),
                        const SizedBox(width: 15),
                        Expanded(
                          child: Text(
                            ayat.teksArab,
                            textAlign: TextAlign.right,
                            style: const TextStyle(
                              fontSize: 26, 
                              fontWeight: FontWeight.bold,
                              height: 2.2, // Memberi jarak antar baris teks Arab
                              fontFamily: 'Amiri', // Jika kamu punya font Arab, bisa dipasang di sini
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    // Terjemahan
                    Text(
                      ayat.teksIndonesia,
                      style: TextStyle(
                        fontSize: 14, 
                        color: Colors.grey.shade800,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}