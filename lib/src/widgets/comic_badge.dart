import 'package:flutter/material.dart';

import '../theme/comic_theme.dart';

class ComicBadge extends StatelessWidget {
  const ComicBadge({
    super.key,
    required this.text,
    this.color = ComicColors.yellow,
  });

  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 6, bottom: 6),
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
      decoration: BoxDecoration(
        color: color,
        border: Border.all(color: ComicColors.black, width: 3),
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontWeight: FontWeight.w900,
          fontSize: 11,
          color: ComicColors.black,
        ),
      ),
    );
  }
}
