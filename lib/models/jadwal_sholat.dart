class JadwalSholat {
  final String imsak;
  final String subuh;
  final String dzuhur;
  final String ashar;
  final String maghrib;
  final String isya;
  final String tanggal;

  JadwalSholat({
    required this.imsak,
    required this.subuh, 
    required this.dzuhur, 
    required this.ashar, 
    required this.maghrib, 
    required this.isya,
    required this.tanggal,
  });

  // Factory untuk memetakan data JSON dari API ke dalam Model
  factory JadwalSholat.fromJson(Map<String, dynamic> json) {
    return JadwalSholat(
      imsak: json['imsak'],
      subuh: json['subuh'],
      dzuhur: json['dzuhur'],
      ashar: json['ashar'],
      maghrib: json['maghrib'],
      isya: json['isya'],
      tanggal: json['tanggal'],
    );
  }
}