import 'package:flutter/material.dart';

import 'ds_bottom_navigation_item.dart';

class BottomNavBubble extends StatelessWidget {
  const BottomNavBubble({
    super.key,
    required this.item,
    required this.style,
  });

  final DSBottomNavigationItem item;
  final DSBottomNavigationStyle style;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: style.resolvedBubbleColor(),
      shape: const CircleBorder(),
      elevation: style.elevation,
      shadowColor: Colors.black.withValues(alpha: 0.2),
      child: ClipOval(
        child: Center(
          child: AnimatedSwitcher(
            duration: style.animationDuration,
            switchInCurve: style.animationCurve,
            switchOutCurve: style.animationCurve,
            layoutBuilder: (currentChild, previousChildren) {
              return Stack(
                alignment: Alignment.center,
                children: <Widget>[...previousChildren, ?currentChild],
              );
            },
            transitionBuilder: (child, animation) {
              final slide = Tween<Offset>(
                begin: const Offset(0, 0.6),
                end: Offset.zero,
              ).animate(animation);
              return FadeTransition(
                opacity: animation,
                child: SlideTransition(position: slide, child: child),
              );
            },
            child: Icon(
              item.activeIcon ?? item.icon,
              key: ValueKey<String>(item.label),
              size: style.iconSize,
              color: style.tintColor,
            ),
          ),
        ),
      ),
    );
  }
}
