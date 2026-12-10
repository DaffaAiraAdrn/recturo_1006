import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'firebase_options.dart';
import 'pages/auth_gate.dart';
import 'providers/auth_provider.dart';
import 'providers/article_provider.dart';
import 'providers/reading_list_provider.dart';
import 'providers/settings_provider.dart';
import 'services/auth_service.dart';
import 'services/database_service.dart';
import 'services/devto_service.dart';
import 'theme/app_theme.dart';

Future<void> main() async {
  // Wajib sebelum memakai plugin (Firebase, shared_preferences) sebelum runApp.
  WidgetsFlutterBinding.ensureInitialized();
  // Hubungkan aplikasi ke proyek Firebase recturo-1006.
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  final prefs = await SharedPreferences.getInstance();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider(AuthService())),
        ChangeNotifierProvider(create: (_) => SettingsProvider(prefs)),
        ChangeNotifierProvider(
          create: (context) => ArticleProvider(
            DevToService(),
            initialTag: context.read<SettingsProvider>().defaultTag,
          )..fetchAll(),
        ),
        ChangeNotifierProxyProvider<AuthProvider, ReadingListProvider>(
          create: (_) => ReadingListProvider(DatabaseService.instance),
          update: (_, auth, reading) => reading!..setUid(auth.user?.uid),
        ),
      ],
      child: const RecturoApp(),
    ),
  );
}

class RecturoApp extends StatelessWidget {
  const RecturoApp({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = context.watch<SettingsProvider>().isDarkMode;
    return MaterialApp(
      title: 'Recturo',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: isDark ? ThemeMode.dark : ThemeMode.light,
      home: const AuthGate(),
    );
  }
}
