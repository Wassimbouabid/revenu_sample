import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/horizontal_list_section.dart';
import '../../../../core/widgets/sparkline.dart';
import '../../domain/market_quote.dart';

part 'market_ticker/quote_card.dart';

class MarketTicker extends StatelessWidget {
  const MarketTicker({required this.quotes, super.key});

  final List<MarketQuote> quotes;

  @override
  Widget build(BuildContext context) {
    return HorizontalListSection(
      height: 78,
      itemCount: quotes.length,
      itemBuilder: (context, i) => _QuoteCard(quote: quotes[i]),
    );
  }
}
