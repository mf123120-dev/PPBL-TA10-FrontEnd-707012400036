import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/catatan.dart';
import '../services/api_service.dart';
import '../utils/kategori.dart';

class CatatanFormPage extends StatefulWidget {
  /// null = mode tambah, terisi = mode edit.
  final Catatan? catatan;
  const CatatanFormPage({super.key, this.catatan});

  @override
  State<CatatanFormPage> createState() => _CatatanFormPageState();
}

class _CatatanFormPageState extends State<CatatanFormPage> {
  final _judulCtrl = TextEditingController();
  final _isiCtrl = TextEditingController();
  DateTime? _tanggal;
  String? _kategori;
  bool _menyimpan = false;

  bool get _modeEdit => widget.catatan != null;

  @override
  void initState() {
    super.initState();
    final c = widget.catatan;
    if (c != null) {
      _judulCtrl.text = c.judul;
      _isiCtrl.text = c.isi;
      _tanggal = DateTime.parse(c.tanggal);
      _kategori = c.kategori;
    }
  }

  @override
  void dispose() {
    _judulCtrl.dispose();
    _isiCtrl.dispose();
    super.dispose();
  }

  void _snack(String pesan) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(pesan)));
  }

  Future<void> _pilihTanggal() async {
    final hasil = await showDatePicker(
      context: context,
      initialDate: _tanggal ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (hasil != null && mounted) {
      setState(() => _tanggal = hasil);
    }
  }

  Future<void> _simpan() async {
    final judul = _judulCtrl.text.trim();
    final isi = _isiCtrl.text.trim();

    if (judul.isEmpty || isi.isEmpty || _tanggal == null || _kategori == null) {
      _snack('Semua input wajib diisi');
      return;
    }

    final data = Catatan(
      judul: judul,
      isi: isi,
      tanggal: DateFormat('yyyy-MM-dd').format(_tanggal!),
      kategori: _kategori!,
    );

    setState(() => _menyimpan = true);
    try {
      if (_modeEdit) {
        await ApiService.ubah(widget.catatan!.id!, data); // HTTP PUT
      } else {
        await ApiService.tambah(data); // HTTP POST
      }
      if (!mounted) return;
      _snack(_modeEdit
          ? 'Catatan berhasil diperbarui'
          : 'Catatan berhasil disimpan');
      Navigator.pop(context, true); // true = daftar perlu dimuat ulang
    } catch (e) {
      if (!mounted) return;
      setState(() => _menyimpan = false);
      _snack('Gagal menyimpan: ${e.toString().replaceFirst('Exception: ', '')}');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_modeEdit ? 'Edit Catatan' : 'Tambah Catatan'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: _judulCtrl,
            textInputAction: TextInputAction.next,
            decoration: const InputDecoration(hintText: 'Judul catatan'),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _isiCtrl,
            minLines: 4,
            maxLines: 8,
            keyboardType: TextInputType.multiline,
            decoration: const InputDecoration(hintText: 'Isi catatan harian'),
          ),
          const SizedBox(height: 12),
          InkWell(
            onTap: _pilihTanggal,
            child: InputDecorator(
              decoration: const InputDecoration(
                suffixIcon: Icon(Icons.calendar_today_outlined),
              ),
              child: Text(
                _tanggal == null
                    ? 'Pilih tanggal'
                    : DateFormat('dd/MM/yyyy').format(_tanggal!),
                style: TextStyle(
                  color: _tanggal == null ? Colors.black54 : null,
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          InputDecorator(
            decoration: const InputDecoration(
              contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                isExpanded: true,
                hint: const Text('Kategori'),
                value: _kategori,
                items: kDaftarKategori
                    .map((k) => DropdownMenuItem(value: k, child: Text(k)))
                    .toList(),
                onChanged: (v) => setState(() => _kategori = v),
              ),
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: _menyimpan ? null : _simpan,
            child: _menyimpan
                ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(
                        strokeWidth: 2, color: Colors.white),
                  )
                : Text(_modeEdit ? 'Simpan Perubahan' : 'Simpan'),
          ),
        ],
      ),
    );
  }
}
