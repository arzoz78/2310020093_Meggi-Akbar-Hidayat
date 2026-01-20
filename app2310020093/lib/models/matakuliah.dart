class Matakuliah {
  final int? id;
  final String kdMtk;
  final String namaMtk;
  final String sks;
  final String semester;
  final String kategori;

  Matakuliah({
    this.id,
    required this.kdMtk,
    required this.namaMtk,
    required this.sks,
    required this.semester,
    required this.kategori,
  });

  factory Matakuliah.fromJson(Map<String, dynamic> json) {
    return Matakuliah(
      id: json['id'],
      kdMtk: json['kd_mtk'],
      namaMtk: json['nama_mtk'],
      sks: json['sks'],
      semester: json['semester'],
      kategori: json['kategori'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'kd_mtk': kdMtk,
      'nama_mtk': namaMtk,
      'sks': sks,
      'semester': semester,
      'kategori': kategori,
    };
  }
}