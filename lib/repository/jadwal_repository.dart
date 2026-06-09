import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import '../models/jadwal_sholat.dart'; // Sesuaikan dengan nama model kita

class JadwalRepository {
  Future<JadwalSholat> getJadwalCianjur() async {
    // Mengambil tanggal hari ini secara otomatis
    String tanggal = DateFormat('yyyy/MM/dd').format(DateTime.now());
    
    // URL API (1205 adalah kode kota Cianjur)
    final String url = 'https://api.myquran.com/v2/sholat/jadwal/1205/$tanggal';

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      // Mengambil data jadwal dari dalam struktur JSON API
      return JadwalSholat.fromJson(data['data']['jadwal']);
    } else {
      throw Exception('Gagal mengambil jadwal sholat');
    }
  }
}