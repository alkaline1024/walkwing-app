import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class AnimatedPopup extends StatefulWidget {
  const AnimatedPopup({
    super.key,
    required this.isOpen,
    required this.child,
    this.onClosed,
  });

  final bool isOpen;
  final Widget child;
  final VoidCallback? onClosed;

  @override
  State<AnimatedPopup> createState() => _AnimatedPopupState();
}

class _AnimatedPopupState extends State<AnimatedPopup>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: 400.ms,
    );

    if (widget.isOpen) {
      _controller.forward();
    }
  }

  @override
  void didUpdateWidget(covariant AnimatedPopup oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.isOpen && !oldWidget.isOpen) {
      _controller.forward();
    }

    if (!widget.isOpen && oldWidget.isOpen) {
      _close();
    }
  }

  Future<void> _close() async {
    await _controller.reverse();
    widget.onClosed?.call();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: Stack(
        children: [
          // dim + blur background
          Positioned.fill(
            child: GestureDetector(
              onTap: _close,
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                child: Container(
                  color: Colors.black.withOpacity(0.45),
                ),
              ),
            ),
          ),

          // dialog card
          Center(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: widget.child,
            ),
          ),
        ],
      ),
    )
        .animate(
          controller: _controller,
          autoPlay: false,
        )
        .scale(
          begin: const Offset(0, 0),
          end: const Offset(1.0, 1.0),
          curve: Curves.easeOutBack,
        )
        .fadeIn();
  }
}
