import 'package:flutter/material.dart';

import '../theme/comic_theme.dart';

class ComicButton extends StatelessWidget {
  const ComicButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.color = ComicColors.red,
  });

  final String label;
  final VoidCallback onPressed;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: color,
            border: Border.all(color: ComicColors.black, width: 4),
            boxShadow: const [
              BoxShadow(
                color: ComicColors.black,
                offset: Offset(4, 4),
                blurRadius: 0,
              ),
            ],
          ),
          child: Text(
            label.toUpperCase(),
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
      ),
    );
  }
}
