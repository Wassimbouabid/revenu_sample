part of '../related_article_card.dart';

class _ParallaxImage extends StatefulWidget {
  const _ParallaxImage({required this.image});

  final String image;

  @override
  State<_ParallaxImage> createState() => _ParallaxImageState();
}

class _ParallaxImageState extends State<_ParallaxImage> {
  final GlobalKey _backgroundKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    final scrollable = Scrollable.of(context);
    return Flow(
      delegate: _ParallaxFlowDelegate(
        scrollable: scrollable,
        itemContext: context,
        backgroundImageKey: _backgroundKey,
      ),
      children: [
        Image.asset(
          widget.image,
          key: _backgroundKey,
          fit: BoxFit.cover,
          cacheWidth: (320 * MediaQuery.devicePixelRatioOf(context)).round(),
          filterQuality: FilterQuality.medium,
          errorBuilder: (context, error, stack) =>
              const ColoredBox(color: Color(0xFFE7E9EE)),
        ),
      ],
    );
  }
}

class _ParallaxFlowDelegate extends FlowDelegate {
  _ParallaxFlowDelegate({
    required this.scrollable,
    required this.itemContext,
    required this.backgroundImageKey,
  }) : super(repaint: scrollable.position);

  final ScrollableState scrollable;
  final BuildContext itemContext;
  final GlobalKey backgroundImageKey;

  static const double _overscan = 100;

  @override
  BoxConstraints getConstraintsForChild(int i, BoxConstraints constraints) {
    return BoxConstraints.tightFor(
      width: constraints.maxWidth + _overscan,
      height: constraints.maxHeight,
    );
  }

  @override
  void paintChildren(FlowPaintingContext context) {
    final scrollableBox = scrollable.context.findRenderObject() as RenderBox;
    final itemBox = itemContext.findRenderObject() as RenderBox;
    final itemOffset = itemBox.localToGlobal(
      itemBox.size.center(Offset.zero),
      ancestor: scrollableBox,
    );

    final viewportDimension = scrollable.position.viewportDimension;
    final scrollFraction = (itemOffset.dx / viewportDimension).clamp(0.0, 1.0);

    final alignment = Alignment(scrollFraction * 2 - 1, 0);

    final backgroundSize =
        (backgroundImageKey.currentContext!.findRenderObject() as RenderBox)
            .size;
    final childRect =
        alignment.inscribe(backgroundSize, Offset.zero & context.size);

    context.paintChild(
      0,
      transform:
          Transform.translate(offset: Offset(childRect.left, 0)).transform,
    );
  }

  @override
  bool shouldRepaint(_ParallaxFlowDelegate oldDelegate) {
    return scrollable != oldDelegate.scrollable ||
        itemContext != oldDelegate.itemContext ||
        backgroundImageKey != oldDelegate.backgroundImageKey;
  }
}
