import 'package:flutter/material.dart';

import 'ds_bottom_navigation_item.dart';

class BottomNavCell extends StatelessWidget {
  const BottomNavCell({
    super.key,
    required this.item,
    required this.active,
    required this.style,
  });

  final DSBottomNavigationItem item;
  final bool active;
  final DSBottomNavigationStyle style;

  @override
  Widget build(BuildContext context) {
    final labelStyle = (style.labelStyle ??
            const TextStyle(fontSize: 12, fontWeight: FontWeight.w500))
        .copyWith(
      color:
          active ? style.resolvedActiveLabelColor() : style.inactiveLabelColor,
    );

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AnimatedOpacity(
            duration: style.animationDuration,
            curve: style.animationCurve,
            opacity: active ? 0 : 1,
            child: Icon(
              item.icon,
              size: style.iconSize,
              color: style.inactiveIconColor,
            ),
          ),
          const SizedBox(height: 4),
          AnimatedDefaultTextStyle(
            duration: style.animationDuration,
            curve: style.animationCurve,
            style: labelStyle,
            child: Text(item.label),
          ),
        ],
      ),
    );
  }
}
