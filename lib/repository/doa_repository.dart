import 'dart:convert';
import 'package:http/http.dart' as http;

class DoaRepository {
  Future<List<dynamic>> getSemuaDoa() async {
    final response = await http.get(Uri.parse('https://doa-doa-api-ahmadramadhan.fly.dev/api'));
    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Gagal ambil data doa');
    }
  }
}