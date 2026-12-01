import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/catatan.dart';

class ApiService {
  static const String baseUrl = 'https://tamodul10dailynote.vercel.app/api';

  static const Map<String, String> _headers = {
    'Accept': 'application/json',
    'Content-Type': 'application/json',
  };

  static const Duration _timeout = Duration(seconds: 20);

  // GET /catatan
  static Future<List<Catatan>> getCatatan() async {
    final res = await http
        .get(Uri.parse('$baseUrl/catatan'), headers: _headers)
        .timeout(_timeout);
    if (res.statusCode != 200) {
      throw Exception('Gagal memuat catatan (kode ${res.statusCode})');
    }
    final body = jsonDecode(res.body) as Map<String, dynamic>;
    final list = body['data'] as List<dynamic>;
    return list
        .map((e) => Catatan.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  // GET /catatan/{id}
  static Future<Catatan> getDetail(int id) async {
    final res = await http
        .get(Uri.parse('$baseUrl/catatan/$id'), headers: _headers)
        .timeout(_timeout);
    if (res.statusCode != 200) {
      throw Exception(_pesanError(res));
    }
    final body = jsonDecode(res.body) as Map<String, dynamic>;
    return Catatan.fromJson(body['data'] as Map<String, dynamic>);
  }

  // POST /catatan
  static Future<void> tambah(Catatan c) async {
    final res = await http
        .post(Uri.parse('$baseUrl/catatan'),
            headers: _headers, body: jsonEncode(c.toJson()))
        .timeout(_timeout);
    if (res.statusCode != 201) {
      throw Exception(_pesanError(res));
    }
  }

  // PUT /catatan/{id}
  static Future<void> ubah(int id, Catatan c) async {
    final res = await http
        .put(Uri.parse('$baseUrl/catatan/$id'),
            headers: _headers, body: jsonEncode(c.toJson()))
        .timeout(_timeout);
    if (res.statusCode != 200) {
      throw Exception(_pesanError(res));
    }
  }

  // DELETE /catatan/{id}
  static Future<void> hapus(int id) async {
    final res = await http
        .delete(Uri.parse('$baseUrl/catatan/$id'), headers: _headers)
        .timeout(_timeout);
    if (res.statusCode != 204) {
      throw Exception(_pesanError(res));
    }
  }

  static String _pesanError(http.Response res) {
    try {
      final body = jsonDecode(res.body) as Map<String, dynamic>;
      return body['message']?.toString() ??
          'Terjadi kesalahan (kode ${res.statusCode})';
    } catch (_) {
      return 'Terjadi kesalahan (kode ${res.statusCode})';
    }
  }
}
