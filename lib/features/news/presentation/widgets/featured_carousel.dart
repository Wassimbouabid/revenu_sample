import 'dart:async';

import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../domain/article.dart';
import 'featured_article_card.dart';

part 'featured_carousel/carousel_dots.dart';

class FeaturedCarousel extends StatefulWidget {
  const FeaturedCarousel({
    required this.articles,
    required this.onArticleTap,
    this.height = 190,
    this.autoPlayInterval = const Duration(seconds: 4),
    super.key,
  });

  final List<Article> articles;
  final ValueChanged<Article> onArticleTap;
  final double height;
  final Duration autoPlayInterval;

  @override
  State<FeaturedCarousel> createState() => _FeaturedCarouselState();
}

class _FeaturedCarouselState extends State<FeaturedCarousel>
    with WidgetsBindingObserver {
  late final PageController _controller = PageController(viewportFraction: 0.9);
  Timer? _autoPlayTimer;
  int _page = 0;
  bool _tickerEnabled = true;
  bool _appActive = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _tickerEnabled = TickerMode.valuesOf(context).enabled;
    _restartAutoPlay();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _appActive = state == AppLifecycleState.resumed;
    _restartAutoPlay();
  }

  void _restartAutoPlay() {
    _autoPlayTimer?.cancel();
    if (!_appActive || !_tickerEnabled) return;
    if (widget.articles.length <= 1) return;
    _autoPlayTimer = Timer(widget.autoPlayInterval, _advance);
  }

  void _advance() {
    if (!mounted || !_controller.hasClients) return;
    final next = (_page + 1) % widget.articles.length;
    _controller.animateToPage(
      next,
      duration: const Duration(milliseconds: 450),
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _autoPlayTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: widget.height,
          child: PageView.builder(
            controller: _controller,
            padEnds: false,
            onPageChanged: (i) {
              _page = i;
              _restartAutoPlay();
            },
            itemCount: widget.articles.length,
            itemBuilder: (context, i) {
              final article = widget.articles[i];
              return Padding(
                padding: EdgeInsets.only(
                  left: AppSpacing.page,
                  right: i == widget.articles.length - 1 ? AppSpacing.page : 0,
                ),
                child: Padding(
                  padding: const EdgeInsets.only(right: AppSpacing.md),
                  child: FeaturedArticleCard(
                    article: article,
                    onTap: () => widget.onArticleTap(article),
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        ExcludeSemantics(
          child: _CarouselDots(
            count: widget.articles.length,
            controller: _controller,
          ),
        ),
      ],
    );
  }
}
