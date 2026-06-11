class Siswa {
  final int? id;
  final String nama;
  final String nis;
  final String? kelas;

  Siswa({this.id, required this.nama, required this.nis, this.kelas});

  factory Siswa.fromJson(Map<String, dynamic> json) {
    return Siswa(
      id: json['id'],
      nama: json['nama'],
      nis: json['nis'].toString(),
      kelas: json['kelas'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nama': nama,
      'nis': nis,
      'kelas': kelas,
    };
  }
}
