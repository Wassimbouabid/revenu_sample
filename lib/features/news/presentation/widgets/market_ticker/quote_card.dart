part of '../market_ticker.dart';

class _QuoteCard extends StatelessWidget {
  const _QuoteCard({required this.quote});

  final MarketQuote quote;

  @override
  Widget build(BuildContext context) {
    final color = quote.isUp ? AppColors.positive : AppColors.negative;
    final sign = quote.isUp ? '+' : '';

    return Semantics(
      label: '${quote.symbol}, ${_formatValue(quote.value)}, '
          '${quote.isUp ? 'en hausse' : 'en baisse'} de '
          '${quote.changePercent.abs().toStringAsFixed(2)} %',
      container: true,
      child: ExcludeSemantics(child: _buildCard(color, sign)),
    );
  }

  Widget _buildCard(Color color, String sign) {
    return Container(
      width: 156,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  quote.symbol,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    color: AppColors.ink,
                  ),
                ),
              ),
              const SizedBox(width: 6),
              Sparkline(points: quote.spark, color: color),
            ],
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Text(
                  _formatValue(quote.value),
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: AppColors.ink,
                  ),
                ),
              ),
              const SizedBox(width: 4),
              Icon(
                quote.isUp ? Icons.arrow_drop_up : Icons.arrow_drop_down,
                size: 18,
                color: color,
              ),
              Text(
                '$sign${quote.changePercent.toStringAsFixed(2)} %',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: color,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  static String _formatValue(double v) {
    final fixed = v.toStringAsFixed(2);
    final parts = fixed.split('.');
    final intPart = parts[0];
    final buffer = StringBuffer();
    for (var i = 0; i < intPart.length; i++) {
      if (i > 0 && (intPart.length - i) % 3 == 0) buffer.write(' ');
      buffer.write(intPart[i]);
    }
    return '$buffer,${parts[1]}';
  }
}
