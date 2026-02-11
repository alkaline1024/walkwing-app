import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class PrimaryButton extends StatelessWidget {
  final String label;
  final IconData? icon;
  final VoidCallback? onTap;
  final bool disabled;
  final bool loading;
  final BoxDecoration decoration;

  const PrimaryButton({
    required this.label,
    this.icon,
    this.onTap,
    this.disabled = false,
    this.loading = false,
    this.decoration = const BoxDecoration(),
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textColor =
        disabled ? Colors.white.withOpacity(0.24) : theme.colorScheme.onPrimary;
    final buttonColor = disabled
        ? Color(0xFFB6BDC9).withOpacity(0.22)
        : theme.colorScheme.primary;
    return Container(
      height: 58,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        color: buttonColor,
        boxShadow: !disabled
            ? [
                BoxShadow(
                  blurRadius: 34,
                  offset: const Offset(0, 12),
                  color: const Color(0xFF00FF9D).withOpacity(0.08),
                )
              ]
            : null,
        border: Border.all(
          width: 1,
          color: Colors.white.withOpacity(0.06),
        ),
      ).copyWith(
        backgroundBlendMode: decoration.backgroundBlendMode,
        color: decoration.color,
        gradient: decoration.gradient,
        image: decoration.image,
        boxShadow: decoration.boxShadow,
        borderRadius: decoration.borderRadius,
        border: decoration.border,
        shape: decoration.shape,
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: disabled || loading ? null : onTap,
        child: Center(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: loading
                ? [CircularProgressIndicator()]
                : [
                    if (icon != null) ...[
                      Icon(
                        icon,
                        size: 18,
                        color: textColor,
                      ),
                      const SizedBox(width: 10),
                    ],
                    Text(
                      label,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: textColor,
                      ),
                    ),
                  ],
          ),
        ),
      ),
    );
  }
}
