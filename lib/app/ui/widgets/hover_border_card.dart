import 'package:flutter/material.dart';

class HoverBorderCard extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  final Color borderColor;
  final double borderRadius;
  final double borderWidth;

  const HoverBorderCard({
    super.key,
    required this.child,
    this.onTap,
    required this.borderColor,
    this.borderRadius = 16,
    this.borderWidth = 2,
  });

  @override
  State<HoverBorderCard> createState() => _HoverBorderCardState();
}

class _HoverBorderCardState extends State<HoverBorderCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        onTapDown: (_) => setState(() => _isHovered = true),
        onTapUp: (_) => setState(() => _isHovered = false),
        onTapCancel: () => setState(() => _isHovered = false),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(widget.borderRadius),
            border: Border.all(
              color: _isHovered ? widget.borderColor : Colors.transparent,
              width: widget.borderWidth,
            ),
          ),
          child: ClipRRect(
            borderRadius:
                BorderRadius.circular(widget.borderRadius - widget.borderWidth),
            child: widget.child,
          ),
        ),
      ),
    );
  }
}
