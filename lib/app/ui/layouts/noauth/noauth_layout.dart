import 'package:flutter/material.dart';

export 'package:flutter_screenutil/flutter_screenutil.dart';

class NoauthLayout extends StatelessWidget {
  const NoauthLayout({
    required this.child,
    required this.title,
    super.key,
  });
  final Widget child;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          title,
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w600,
                color: Theme.of(context).colorScheme.primary,
              ),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: child,
    );
  }
}
