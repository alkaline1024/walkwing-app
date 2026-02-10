import 'package:flutter/material.dart';
import 'package:walkwing/app/ui/theme/new_theme.dart';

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
    return Theme(
      data: WalkWingTheme.darkTheme,
      child: Scaffold(
        appBar: null,
        body: child,
      ),
    );
  }
}
