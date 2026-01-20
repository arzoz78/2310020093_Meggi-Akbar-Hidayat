class JadwalMatakuliah {
  final int? id;
  final String kdMtk;
  final String nidn;
  final String semester;
  final String prodi;

  JadwalMatakuliah({
    this.id,
    required this.kdMtk,
    required this.nidn,
    required this.semester,
    required this.prodi,
  });

  factory JadwalMatakuliah.fromJson(Map<String, dynamic> json) {
    return JadwalMatakuliah(
      id: json['id'],
      kdMtk: json['kd_mtk'],
      nidn: json['nidn'],
      semester: json['semester'],
      prodi: json['prodi'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'kd_mtk': kdMtk,
      'nidn': nidn,
      'semester': semester,
      'prodi': prodi,
    };
  }
}