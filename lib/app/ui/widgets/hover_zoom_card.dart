import 'package:flutter/material.dart';

class HoverZoomCard extends StatefulWidget {
  const HoverZoomCard({
    super.key,
    required this.imageUrl,
    required this.child,
    this.onTap,
    this.borderRadius = 16,
    this.zoomScale = 1.15,
    this.duration = const Duration(milliseconds: 200),
  });

  final String imageUrl;
  final Widget child;
  final VoidCallback? onTap;
  final double borderRadius;
  final double zoomScale;
  final Duration duration;

  @override
  State<HoverZoomCard> createState() => _HoverZoomCardState();
}

class _HoverZoomCardState extends State<HoverZoomCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: widget.duration,
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: widget.zoomScale).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      onTapDown: (_) => _controller.forward(),
      onTapUp: (_) => _controller.reverse(),
      onTapCancel: () => _controller.reverse(),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(widget.borderRadius),
        child: Stack(
          fit: StackFit.expand,
          children: [
            AnimatedBuilder(
              animation: _scaleAnimation,
              builder: (context, child) {
                return Transform.scale(
                  scale: _scaleAnimation.value,
                  child: child,
                );
              },
              child: Image.network(
                widget.imageUrl,
                fit: BoxFit.cover,
              ),
            ),
            widget.child,
          ],
        ),
      ),
    );
  }
}
