import 'package:flutter/material.dart';

class NotchedBottomNavShape extends ShapeBorder {
  const NotchedBottomNavShape({
    required this.notchCenterX,
    this.notchRadius = 30,
    this.cornerRadius = 36,
  });

  final double notchCenterX;
  final double notchRadius;
  final double cornerRadius;

  @override
  EdgeInsetsGeometry get dimensions => EdgeInsets.zero;

  @override
  Path getInnerPath(Rect rect, {TextDirection? textDirection}) =>
      getOuterPath(rect, textDirection: textDirection);

  @override
  Path getOuterPath(Rect rect, {TextDirection? textDirection}) {
    final cx = notchCenterX.clamp(rect.left, rect.right);

    final guest = Rect.fromCircle(
      center: Offset(cx, rect.top),
      radius: notchRadius,
    );
    final notched = const CircularNotchedRectangle().getOuterPath(rect, guest);
    final pill = Path()
      ..addRRect(
        RRect.fromRectAndRadius(rect, Radius.circular(cornerRadius)),
      );
    return Path.combine(PathOperation.intersect, notched, pill);
  }

  @override
  void paint(Canvas canvas, Rect rect, {TextDirection? textDirection}) {}

  @override
  ShapeBorder scale(double t) => NotchedBottomNavShape(
        notchCenterX: notchCenterX * t,
        notchRadius: notchRadius * t,
        cornerRadius: cornerRadius * t,
      );

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is NotchedBottomNavShape &&
        other.notchCenterX == notchCenterX &&
        other.notchRadius == notchRadius &&
        other.cornerRadius == cornerRadius;
  }

  @override
  int get hashCode => Object.hash(notchCenterX, notchRadius, cornerRadius);
}
