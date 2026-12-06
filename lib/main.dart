import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'pages/main_shell.dart';
import 'providers/article_provider.dart';
import 'services/devto_service.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => ArticleProvider(DevToService())..fetchAll(),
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
