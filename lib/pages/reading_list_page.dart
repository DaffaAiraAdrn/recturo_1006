import 'package:flutter/material.dart';

/// Daftar bacaan (koleksi artikel tersimpan).
/// Sementara masih kosong; diisi data SQLite pada langkah 6–7.
class ReadingListPage extends StatelessWidget {
  const ReadingListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Bacaan')),
      body: const Center(child: Text('Segera hadir')),
    );
  }
}
