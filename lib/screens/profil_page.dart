import 'package:flutter/material.dart';
import '../theme.dart';

class ProfilPage extends StatelessWidget {
  const ProfilPage({super.key});

  static const nama = 'Muhammad Fauzan Firdaus';
  static const nim = '707012400036';
  static const kelas = 'D4 SIKC 48-05';

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        const SizedBox(height: 16),
        const CircleAvatar(
          radius: 48,
          backgroundColor: kUnguTombol,
          child: Icon(Icons.person, size: 56, color: Colors.white),
        ),
        const SizedBox(height: 24),
        Card(
          child: Column(
            children: const [
              ListTile(leading: Icon(Icons.badge_outlined), title: Text('Nama'), subtitle: Text(nama)),
              Divider(height: 1),
              ListTile(leading: Icon(Icons.numbers), title: Text('NIM'), subtitle: Text(nim)),
              Divider(height: 1),
              ListTile(leading: Icon(Icons.school_outlined), title: Text('Kelas'), subtitle: Text(kelas)),
            ],
          ),
        ),
      ],
    );
  }
}
