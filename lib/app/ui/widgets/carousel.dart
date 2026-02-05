import 'dart:async';

import 'package:flutter/material.dart';

class AutoCarousel extends StatefulWidget {
  final List<Widget> items;
  final double height;
  final bool showIndicator;
  final bool infiniteScroll;

  const AutoCarousel({
    super.key,
    required this.items,
    this.height = 180,
    this.showIndicator = false,
    this.infiniteScroll = false,
  });

  @override
  State<AutoCarousel> createState() => _AutoCarouselState();
}

class _AutoCarouselState extends State<AutoCarousel> {
  late final PageController _controller;
  int _currentIndex = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _controller = PageController(
      viewportFraction: 0.85,
    );
    // Only start auto-scroll timer if there are more than 1 item
    if (widget.items.length > 1) {
      _timer = Timer.periodic(const Duration(seconds: 3), (_) {
        if (_controller.hasClients) {
          final nextIndex = (_currentIndex + 1) % widget.items.length;
          if (nextIndex == 0 && widget.infiniteScroll) {
            // Jump to first without animation, then let next cycle animate
            _controller.jumpToPage(0);
            _currentIndex = 0;
          } else {
            _controller.animateToPage(
              nextIndex,
              duration: const Duration(milliseconds: 400),
              curve: Curves.easeInOut,
            );
          }
        }
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // If there's only one item, show it directly without PageView
    if (widget.items.length == 1) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            height: widget.height,
            child: Padding(
              padding: const EdgeInsets.only(left: 16, right: 6),
              child: widget.items.first,
            ),
          ),
        ],
      );
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: widget.height,
          child: PageView.builder(
            controller: _controller,
            padEnds: false,
            itemCount: widget.items.length,
            onPageChanged: (index) {
              setState(() {
                _currentIndex = index;
              });
            },
            itemBuilder: (_, i) {
              return Padding(
                padding: const EdgeInsets.only(
                  left: 16,
                  right: 6,
                ),
                child: widget.items[i],
              );
            },
          ),
        ),
        if (widget.showIndicator) ...[
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              widget.items.length,
              (i) {
                final colorScheme = Theme.of(context).colorScheme;
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: i == _currentIndex ? 24 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                    color: i == _currentIndex
                        ? colorScheme.primary
                        : colorScheme.onSurface.withOpacity(0.3),
                  ),
                );
              },
            ),
          ),
        ],
      ],
    );
  }
}
