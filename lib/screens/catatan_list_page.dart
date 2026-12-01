import 'package:flutter/material.dart';
import '../models/catatan.dart';
import '../services/api_service.dart';
import '../utils/kategori.dart';
import 'catatan_detail_page.dart';
import 'catatan_form_page.dart';

class CatatanListPage extends StatefulWidget {
  const CatatanListPage({super.key});

  @override
  State<CatatanListPage> createState() => _CatatanListPageState();
}

class _CatatanListPageState extends State<CatatanListPage> {
  late Future<List<Catatan>> _future;

  @override
  void initState() {
    super.initState();
    _future = ApiService.getCatatan();
  }

  void _muatUlang() {
    setState(() {
      _future = ApiService.getCatatan();
    });
  }

  Future<void> _tarikRefresh() async {
    _muatUlang();
    try {
      await _future;
    } catch (_) {}
  }

  Future<void> _bukaTambah() async {
    final berhasil = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => const CatatanFormPage()),
    );
    if (berhasil == true) _muatUlang();
  }

  Future<void> _bukaDetail(int id) async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => CatatanDetailPage(id: id)),
    );
    _muatUlang(); // detail bisa mengedit/menghapus
  }

  Widget _pesan(IconData ikon, String teks, {bool tombolCobaLagi = false}) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(ikon, size: 56, color: Colors.black38),
            const SizedBox(height: 12),
            Text(teks, textAlign: TextAlign.center),
            if (tombolCobaLagi) ...[
              const SizedBox(height: 12),
              OutlinedButton(onPressed: _muatUlang, child: const Text('Coba lagi')),
            ],
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder<List<Catatan>>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return _pesan(Icons.wifi_off,
                'Gagal terhubung ke server. Periksa koneksi internet kamu.',
                tombolCobaLagi: true);
          }
          final data = snapshot.data ?? [];
          if (data.isEmpty) {
            return _pesan(Icons.note_alt_outlined,
                'Belum ada catatan. Tekan tombol + untuk menambah.');
          }
          return RefreshIndicator(
            onRefresh: _tarikRefresh,
            child: ListView.builder(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(12, 12, 12, 88),
              itemCount: data.length,
              itemBuilder: (context, i) {
                final c = data[i];
                return Card(
                  color: warnaKategori(c.kategori),
                  elevation: 0,
                  margin: const EdgeInsets.only(bottom: 10),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () => _bukaDetail(c.id!),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(c.judul,
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 15)),
                          const SizedBox(height: 4),
                          Text(c.isi, maxLines: 2, overflow: TextOverflow.ellipsis),
                          const SizedBox(height: 6),
                          Text('${c.kategori} · ${formatTanggal(c.tanggal)}',
                              style: const TextStyle(
                                  fontSize: 12, color: Colors.black54)),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _bukaTambah,
        child: const Icon(Icons.add),
      ),
    );
  }
}
