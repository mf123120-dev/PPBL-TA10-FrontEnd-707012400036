import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

const List<String> kDaftarKategori = ['Kuliah', 'Tugas', 'Pribadi', 'Lainnya'];

Color warnaKategori(String kategori) {
  switch (kategori) {
    case 'Kuliah':
      return const Color(0xFFEDE9FE); // lavender
    case 'Tugas':
      return const Color(0xFFFEF3C7); // kuning
    case 'Pribadi':
      return const Color(0xFFDCFCE7); // hijau
    default:
      return const Color(0xFFF3F4F6); // abu-abu
  }
}

/// Ubah 'yyyy-MM-dd' menjadi teks tanggal Indonesia.
String formatTanggal(String iso, {String pola = 'd MMM yyyy'}) {
  return DateFormat(pola, 'id_ID').format(DateTime.parse(iso));
}
