import 'package:flutter/material.dart';

import 'theme/comic_theme.dart';
import 'screens/root_screen.dart';

class ComicRadarApp extends StatelessWidget {
  const ComicRadarApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Comic Radar',
      debugShowCheckedModeBanner: false,
      theme: ComicTheme.light(),
      home: const RootScreen(),
    );
  }
}
