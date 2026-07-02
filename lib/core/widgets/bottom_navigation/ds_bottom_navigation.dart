import 'package:flutter/material.dart';

import 'bottom_nav_bubble.dart';
import 'bottom_nav_cell.dart';
import 'bottom_nav_shape.dart';
import 'ds_bottom_navigation_item.dart';

class DSBottomNavigation extends StatefulWidget {
  const DSBottomNavigation({
    super.key,
    required this.items,
    required this.currentIndex,
    required this.onTap,
    this.style = const DSBottomNavigationStyle(),
  }) : assert(items.length >= 2, 'Provide at least 2 items');

  final List<DSBottomNavigationItem> items;
  final int currentIndex;
  final ValueChanged<int> onTap;
  final DSBottomNavigationStyle style;

  @override
  State<DSBottomNavigation> createState() => _DSBottomNavigationState();
}

class _DSBottomNavigationState extends State<DSBottomNavigation>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctl = AnimationController(
    vsync: this,
    duration: widget.style.animationDuration,
    value: 1,
  );

  late CurvedAnimation _indexCurve = CurvedAnimation(
    parent: _ctl,
    curve: widget.style.animationCurve,
  );

  late Animation<double> _indexAnim =
      AlwaysStoppedAnimation<double>(widget.currentIndex.toDouble());

  late final CurvedAnimation _bubbleCurve = CurvedAnimation(
    parent: _ctl,
    curve: Curves.easeInOut,
  );
  late final Animation<double> _bubbleScale = TweenSequence<double>([
    TweenSequenceItem(tween: Tween(begin: 1, end: 1.08), weight: 45),
    TweenSequenceItem(tween: Tween(begin: 1.08, end: 1), weight: 55),
  ]).animate(_bubbleCurve);

  late int _previousIndex = widget.currentIndex;

  @override
  void didUpdateWidget(covariant DSBottomNavigation oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.style.animationDuration != widget.style.animationDuration) {
      _ctl.duration = widget.style.animationDuration;
    }
    if (oldWidget.currentIndex != widget.currentIndex) {
      _indexCurve.dispose();
      _indexCurve = CurvedAnimation(
        parent: _ctl,
        curve: widget.style.animationCurve,
      );
      _indexAnim = Tween<double>(
        begin: _previousIndex.toDouble(),
        end: widget.currentIndex.toDouble(),
      ).animate(_indexCurve);
      _previousIndex = widget.currentIndex;
      _ctl.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _indexCurve.dispose();
    _bubbleCurve.dispose();
    _ctl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final style = widget.style;
    final bubbleOverhang = style.bubbleSize / 2 + 4;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: style.horizontalMargin),
      child: SizedBox(
        height: style.barHeight + bubbleOverhang,
        child: AnimatedBuilder(
          animation: _indexAnim,
          builder: (context, _) {
            return LayoutBuilder(
              builder: (context, constraints) {
                final width = constraints.maxWidth;
                final itemWidth = width / widget.items.length;

                final isRtl = Directionality.of(context) == TextDirection.rtl;
                final logicalIdx = _indexAnim.value;
                final visualIdx =
                    isRtl ? (widget.items.length - 1 - logicalIdx) : logicalIdx;
                final notchX = itemWidth * (visualIdx + 0.5);

                return Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: 0,
                      height: style.barHeight,
                      child: Material(
                        animationDuration: Duration.zero,
                        color: style.backgroundColor,
                        elevation: style.elevation,
                        shadowColor: Colors.black.withValues(alpha: 0.15),
                        shape: NotchedBottomNavShape(
                          notchCenterX: notchX,
                          notchRadius: style.bubbleSize / 2 + 4,
                          cornerRadius: style.cornerRadius,
                        ),
                        child: Row(
                          children: List.generate(widget.items.length, (i) {
                            final active = i == widget.currentIndex;
                            return Expanded(
                              child: InkWell(
                                onTap: () => widget.onTap(i),
                                splashFactory: NoSplash.splashFactory,
                                highlightColor: Colors.transparent,
                                child: BottomNavCell(
                                  item: widget.items[i],
                                  active: active,
                                  style: style,
                                ),
                              ),
                            );
                          }),
                        ),
                      ),
                    ),
                    Positioned(
                      left: notchX - style.bubbleSize / 2,
                      top: 0,
                      width: style.bubbleSize,
                      height: style.bubbleSize,
                      child: ScaleTransition(
                        scale: _bubbleScale,
                        child: BottomNavBubble(
                          item: widget.items[widget.currentIndex],
                          style: style,
                        ),
                      ),
                    ),
                  ],
                );
              },
            );
          },
        ),
      ),
    );
  }
}
