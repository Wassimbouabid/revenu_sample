part of '../article_thumbnail.dart';

class _PaintedThumbnail extends StatelessWidget {
  const _PaintedThumbnail({
    required this.category,
    required this.seed,
    required this.showIcon,
  });

  final NewsCategory category;
  final int seed;
  final bool showIcon;

  @override
  Widget build(BuildContext context) {
    final base = category.color;
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color.lerp(base, Colors.black, 0.10)!,
            Color.lerp(base, Colors.black, 0.45)!,
          ],
        ),
      ),
      child: CustomPaint(
        painter: _CurvePainter(seed: seed),
        child: showIcon
            ? Align(
                alignment: Alignment.bottomRight,
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Icon(
                    category.icon,
                    color: Colors.white.withValues(alpha: 0.35),
                    size: 26,
                  ),
                ),
              )
            : null,
      ),
    );
  }
}

class _CurvePainter extends CustomPainter {
  const _CurvePainter({required this.seed});

  final int seed;

  @override
  void paint(Canvas canvas, Size size) {
    final rnd = math.Random(seed);
    const points = 6;
    final path = Path()..moveTo(0, size.height);

    final ys = List<double>.generate(points, (i) {
      final t = i / (points - 1);
      final base = size.height * (0.72 - t * 0.34);
      final noise = (rnd.nextDouble() - 0.5) * size.height * 0.18;
      return (base + noise).clamp(size.height * 0.20, size.height * 0.85);
    });

    path.lineTo(0, ys.first);
    for (var i = 1; i < points; i++) {
      final x1 = size.width * (i - 0.5) / (points - 1);
      final x2 = size.width * i / (points - 1);
      final prev = ys[i - 1];
      final curr = ys[i];
      path.cubicTo(x1, prev, x1, curr, x2, curr);
    }
    path
      ..lineTo(size.width, size.height)
      ..close();

    canvas.drawPath(
      path,
      Paint()..color = Colors.white.withValues(alpha: 0.10),
    );

    final stroke = Path()..moveTo(0, ys.first);
    for (var i = 1; i < points; i++) {
      final x1 = size.width * (i - 0.5) / (points - 1);
      final x2 = size.width * i / (points - 1);
      stroke.cubicTo(x1, ys[i - 1], x1, ys[i], x2, ys[i]);
    }
    canvas.drawPath(
      stroke,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..color = Colors.white.withValues(alpha: 0.28),
    );
  }

  @override
  bool shouldRepaint(_CurvePainter oldDelegate) => oldDelegate.seed != seed;
}
