import 'package:flutter/material.dart';
import '../models/catatan.dart';
import '../services/api_service.dart';
import '../theme.dart';
import '../utils/kategori.dart';
import 'catatan_form_page.dart';

class CatatanDetailPage extends StatefulWidget {
  final int id;
  const CatatanDetailPage({super.key, required this.id});

  @override
  State<CatatanDetailPage> createState() => _CatatanDetailPageState();
}

class _CatatanDetailPageState extends State<CatatanDetailPage> {
  late Future<Catatan> _future;

  @override
  void initState() {
    super.initState();
    _future = ApiService.getDetail(widget.id);
  }

  void _muat() {
    setState(() {
      _future = ApiService.getDetail(widget.id);
    });
  }

  Future<void> _edit(Catatan c) async {
    final berhasil = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => CatatanFormPage(catatan: c)),
    );
    if (berhasil == true) _muat();
  }

  Future<void> _hapus(Catatan c) async {
    final yakin = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        icon: const Icon(Icons.delete_outline, color: Colors.red),
        title: const Text('Hapus Catatan?'),
        content: const Text('Apakah Anda yakin ingin menghapus catatan ini?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Hapus', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
    if (yakin != true) return;

    try {
      await ApiService.hapus(c.id!);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Catatan berhasil dihapus')),
      );
      Navigator.pop(context); // kembali ke daftar, yang memuat ulang datanya
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text('Gagal menghapus: ${e.toString().replaceFirst('Exception: ', '')}')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Catatan')),
      body: FutureBuilder<Catatan>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError || !snapshot.hasData) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('Gagal memuat detail catatan.'),
                  const SizedBox(height: 8),
                  OutlinedButton(onPressed: _muat, child: const Text('Coba lagi')),
                ],
              ),
            );
          }
          final c = snapshot.data!;
          return Container(
            color: Colors.white,
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Text(c.judul,
                    style: const TextStyle(
                        fontSize: 22, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Text(
                  '${formatTanggal(c.tanggal, pola: 'd MMMM yyyy')} · ${c.kategori}',
                  style: const TextStyle(color: kUnguTombol),
                ),
                const Divider(height: 32),
                Text(c.isi, style: const TextStyle(fontSize: 16, height: 1.4)),
                const SizedBox(height: 32),
                ElevatedButton(
                  onPressed: () => _edit(c),
                  child: const Text('Edit'),
                ),
                const SizedBox(height: 10),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red.shade600,
                  ),
                  onPressed: () => _hapus(c),
                  child: const Text('Hapus'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
