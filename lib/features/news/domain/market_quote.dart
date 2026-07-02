class MarketQuote {
  const MarketQuote({
    required this.symbol,
    required this.value,
    required this.changePercent,
    required this.spark,
  });

  final String symbol;
  final double value;
  final double changePercent;

  final List<double> spark;

  bool get isUp => changePercent >= 0;
}
