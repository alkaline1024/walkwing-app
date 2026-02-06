import 'package:flutter/widgets.dart';

class MissionBadge extends StatelessWidget {
  const MissionBadge({
    required this.text,
    required this.bg,
    required this.fg,
    this.margin,
    super.key,
  });

  final String text;
  final Color bg;
  final Color fg;
  final EdgeInsets? margin;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      margin: margin,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: fg,
        ),
      ),
    );
  }
}
