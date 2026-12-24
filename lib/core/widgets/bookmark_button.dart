import 'package:flutter/material.dart';

class BookmarkButton extends StatelessWidget {
  const BookmarkButton({
    super.key,
    required this.isBookmarked,
    required this.onPressed,
    this.iconSize = 24,
    this.color,
  });

  final bool isBookmarked;
  final VoidCallback onPressed;
  final double iconSize;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: isBookmarked ? 'Remove bookmark' : 'Save bookmark',
      onPressed: onPressed,
      iconSize: iconSize,
      padding: EdgeInsets.zero,
      constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
      visualDensity: VisualDensity.compact,
      color: color,
      icon: Icon(
        isBookmarked ? Icons.bookmark : Icons.bookmark_border_outlined,
      ),
    );
  }
}
