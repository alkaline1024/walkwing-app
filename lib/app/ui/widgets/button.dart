import 'package:flutter/material.dart';

class SubmitButton extends StatelessWidget {
  const SubmitButton({
    required this.title,
    required this.onPressed,
    this.icon,
    this.fontSize = 16,
    this.enabled = true,
    this.padding,
    super.key,
  });

  final String title;
  final VoidCallback? onPressed;
  final Icon? icon;
  final bool enabled;
  final double fontSize;
  final EdgeInsets? padding;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      style: ElevatedButton.styleFrom(
        padding: padding,
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.onPrimary,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      onPressed: enabled ? onPressed : null,
      icon: icon ?? const SizedBox.shrink(),
      label: Text(
        title,
        style: TextStyle(
          fontSize: fontSize,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class OutlineButton extends StatelessWidget {
  const OutlineButton({
    required this.title,
    required this.onPressed,
    this.icon,
    this.fontSize = 16,
    this.enabled = true,
    this.padding,
    super.key,
  });

  final String title;
  final VoidCallback? onPressed;
  final Icon? icon;
  final bool enabled;
  final double fontSize;
  final EdgeInsets? padding;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      style: OutlinedButton.styleFrom(
        padding: padding,
        foregroundColor: Theme.of(context).colorScheme.onSurface,
        side: BorderSide(color: Theme.of(context).colorScheme.outline),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      onPressed: enabled ? onPressed : null,
      icon: icon ?? const SizedBox.shrink(),
      label: Text(
        title,
        style: TextStyle(
          fontSize: fontSize,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class AbortButton extends StatelessWidget {
  const AbortButton({
    required this.title,
    required this.onPressed,
    this.icon,
    this.enabled = true,
    super.key,
  });

  final String title;
  final VoidCallback? onPressed;
  final Icon? icon;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      style: ElevatedButton.styleFrom(
        backgroundColor: Theme.of(context).disabledColor,
        foregroundColor: Theme.of(context).colorScheme.onPrimary,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        minimumSize: const Size(0, 48), // กำหนดความสูงขั้นต่ำแต่ไม่ตายตัว
      ),
      onPressed: enabled ? onPressed : null,
      icon: icon ?? const SizedBox.shrink(),
      label: Text(
        title,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class TabButton extends StatelessWidget {
  const TabButton({
    super.key,
    this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
    this.isOutlined = false,
    this.direction = Axis.vertical,
  });

  final IconData? icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final bool isOutlined;
  final Axis direction;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final backgroundColor = isOutlined 
        ? Colors.transparent 
        : (isSelected ? theme.colorScheme.primary : theme.colorScheme.surfaceContainer);

    final borderColor = isOutlined
        ? (isSelected ? theme.colorScheme.primary : theme.colorScheme.outline)
        : Colors.transparent;

    final contentColor = isOutlined
        ? (isSelected ? theme.colorScheme.primary : theme.disabledColor)
        : (isSelected ? theme.colorScheme.onPrimary : theme.disabledColor);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: direction == Axis.vertical ? (icon == null ? 40 : 60) : 48,
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(12),
          border: isOutlined ? Border.all(
                  color: borderColor,
                  width: isSelected ? 1.5 : 1.0,
          ) : null,
        ),
        child: Flex(
          direction: direction,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) ...[
              Icon(
                icon,
                size: 24,
                color: contentColor,
              ),
              SizedBox(
                width: direction == Axis.horizontal ? 8 : 0,
                height: direction == Axis.vertical ? 8 : 0,
              ),
            ],
            Text(
              label,
              style: TextStyle(
                color: contentColor,
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
