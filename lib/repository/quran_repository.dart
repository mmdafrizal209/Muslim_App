import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/surah.dart';
import '../models/ayat.dart'; // Pastikan file ayat.dart sudah kamu buat di folder models

class QuranRepository {
  // Fungsi untuk mengambil daftar 114 surat
  Future<List<Surah>> getDaftarSurah() async {
    final response = await http.get(Uri.parse('https://equran.id/api/v2/surat'));

    if (response.statusCode == 200) {
      List data = json.decode(response.body)['data'];
      return data.map((json) => Surah.fromJson(json)).toList();
    } else {
      throw Exception('Gagal memuat daftar surat');
    }
  }

  // Fungsi baru untuk mengambil detail ayat berdasarkan nomor surat
  Future<List<Ayat>> getDetailSurah(int nomor) async {
    final response = await http.get(Uri.parse('https://equran.id/api/v2/surat/$nomor'));

    if (response.statusCode == 200) {
      // Mengambil list ayat dari dalam data json
      List data = json.decode(response.body)['data']['ayat'];
      return data.map((json) => Ayat.fromJson(json)).toList();
    } else {
      throw Exception('Gagal memuat ayat');
    }
  }
}