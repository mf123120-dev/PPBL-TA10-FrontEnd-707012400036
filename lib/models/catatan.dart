class Catatan {
  final int? id;
  final String judul;
  final String isi;
  final String tanggal; // format yyyy-MM-dd
  final String kategori;

  const Catatan({
    this.id,
    required this.judul,
    required this.isi,
    required this.tanggal,
    required this.kategori,
  });

  factory Catatan.fromJson(Map<String, dynamic> json) {
    return Catatan(
      id: int.parse(json['id'].toString()),
      judul: json['judul'] as String,
      isi: json['isi'] as String,
      tanggal: json['tanggal'].toString().substring(0, 10),
      kategori: json['kategori'] as String,
    );
  }

  Map<String, dynamic> toJson() => {
        'judul': judul,
        'isi': isi,
        'tanggal': tanggal,
        'kategori': kategori,
      };
}
