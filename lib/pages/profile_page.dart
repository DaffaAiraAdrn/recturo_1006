import 'package:flutter/material.dart';

/// Profil dan pengaturan.
/// Sementara masih kosong; diisi tema gelap, topik bawaan, dan tombol keluar
/// pada langkah 8–9.
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profil')),
      body: const Center(child: Text('Segera hadir')),
    );
  }
}
