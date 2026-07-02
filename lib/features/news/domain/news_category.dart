import 'package:flutter/material.dart';

enum NewsCategory {
  bourse('Bourse', Color(0xFF1B5FCB), Icons.show_chart),
  immobilier('Immobilier', Color(0xFF0E8A6B), Icons.apartment),
  placements('Placements', Color(0xFF5A3EC8), Icons.savings),
  fiscalite('Fiscalité', Color(0xFFC77700), Icons.receipt_long),
  assurance('Assurance', Color(0xFF8E44AD), Icons.shield_moon),
  retraite('Retraite', Color(0xFFCF5C1E), Icons.beach_access);

  const NewsCategory(this.label, this.color, this.icon);

  final String label;
  final Color color;
  final IconData icon;
}
