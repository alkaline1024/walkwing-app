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
  int _virtualPageIndex = 0;
  int _displayIndex = 0;
  late final Timer _timer;

  // For infinite scroll, we use a large virtual item count
  static const int _infiniteMultiplier = 1000;

  int get _virtualItemCount => widget.infiniteScroll
      ? widget.items.length * _infiniteMultiplier
      : widget.items.length;

  int get _initialPage => widget.infiniteScroll
      ? (widget.items.length * (_infiniteMultiplier ~/ 2))
      : 0;

  @override
  void initState() {
    super.initState();
    _virtualPageIndex = _initialPage;
    _controller = PageController(
      viewportFraction: 0.85,
      initialPage: _initialPage,
    );
    _timer = Timer.periodic(const Duration(seconds: 3), (_) {
      if (_controller.hasClients) {
        if (widget.infiniteScroll) {
          // Infinite loop - just keep incrementing
          _virtualPageIndex++;
          _controller.animateToPage(
            _virtualPageIndex,
            duration: const Duration(milliseconds: 400),
            curve: Curves.easeInOut,
          );
        } else {
          // Scroll back to first when reaching end
          if (_virtualPageIndex >= widget.items.length - 1) {
            _virtualPageIndex = 0;
          } else {
            _virtualPageIndex++;
          }
          _controller.animateToPage(
            _virtualPageIndex,
            duration: const Duration(milliseconds: 400),
            curve: Curves.easeInOut,
          );
        }
      }
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: widget.height,
          child: PageView.builder(
            controller: _controller,
            padEnds: false,
            itemCount: _virtualItemCount,
            onPageChanged: (index) {
              setState(() {
                _virtualPageIndex = index;
                _displayIndex =
                    widget.infiniteScroll ? index % widget.items.length : index;
              });
            },
            itemBuilder: (_, i) {
              final actualIndex =
                  widget.infiniteScroll ? i % widget.items.length : i;
              return Padding(
                padding: const EdgeInsets.only(
                  left: 16,
                  right: 6,
                ),
                child: widget.items[actualIndex],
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
                  width: i == _displayIndex ? 24 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                    color: i == _displayIndex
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
