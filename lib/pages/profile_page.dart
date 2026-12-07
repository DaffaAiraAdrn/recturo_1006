import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/settings_provider.dart';
import '../widgets/topic_chips.dart';

/// Profil dan pengaturan aplikasi.
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Profil')),
      body: ListView(
        // Jarak ke tepi layar, sama seperti halaman Bacaan.
        padding: const EdgeInsets.all(16),
        children: [
          const SizedBox(height: 8),
          const CircleAvatar(radius: 40, child: Icon(Icons.person, size: 40)),
          const SizedBox(height: 12),
          const Text(
            'Tamu',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 24),
          const Padding(
            padding: EdgeInsets.only(left: 4, bottom: 8),
            child: Text(
              'Pengaturan',
              style: TextStyle(fontWeight: FontWeight.w600, color: Colors.grey),
            ),
          ),
          // Setiap pengaturan di kartunya sendiri, dipisah ruang kosong.
          Card(
            margin: EdgeInsets.zero,
            clipBehavior: Clip.antiAlias,
            child: SwitchListTile(
              secondary: const Icon(Icons.dark_mode_outlined),
              title: const Text('Mode Gelap'),
              value: settings.isDarkMode,
              onChanged: (value) => settings.setDarkMode(value),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            margin: EdgeInsets.zero,
            clipBehavior: Clip.antiAlias,
            child: ListTile(
              leading: const Icon(Icons.tag),
              title: const Text('Topik bawaan'),
              subtitle: const Text('Dibuka pertama kali saat aplikasi dimulai'),
              trailing: DropdownButton<String>(
                value: settings.defaultTag,
                underline: const SizedBox(),
                items: TopicChips.topics
                    .map((t) => DropdownMenuItem(value: t, child: Text('#$t')))
                    .toList(),
                onChanged: (value) {
                  if (value != null) settings.setDefaultTag(value);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
