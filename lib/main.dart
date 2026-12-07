import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'pages/main_shell.dart';
import 'providers/article_provider.dart';
import 'services/devto_service.dart';
import 'theme/app_theme.dart';
import 'providers/reading_list_provider.dart';
import 'services/database_service.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => ArticleProvider(DevToService())..fetchAll(),
        ),
        ChangeNotifierProvider(
          create: (_) => ReadingListProvider(DatabaseService.instance)..load(),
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
    return MaterialApp(
      title: 'Recturo',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const MainShell(),
    );
  }
}
