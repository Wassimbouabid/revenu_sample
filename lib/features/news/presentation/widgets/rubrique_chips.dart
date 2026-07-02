import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/horizontal_list_section.dart';
import '../../domain/news_category.dart';

part 'rubrique_chips/chip.dart';

class RubriqueChips extends StatelessWidget {
  const RubriqueChips({
    required this.rubriques,
    required this.selected,
    required this.onSelected,
    super.key,
  });

  final List<NewsCategory> rubriques;
  final NewsCategory? selected;
  final ValueChanged<NewsCategory?> onSelected;

  @override
  Widget build(BuildContext context) {
    return HorizontalListSection(
      height: 40,
      itemCount: rubriques.length + 1,
      spacing: AppSpacing.sm,
      itemBuilder: (context, i) {
        if (i == 0) {
          return _Chip(
            label: 'À la une',
            color: AppColors.primary,
            selected: selected == null,
            onTap: () => onSelected(null),
          );
        }
        final rubrique = rubriques[i - 1];
        return _Chip(
          label: rubrique.label,
          color: rubrique.color,
          selected: selected == rubrique,
          onTap: () => onSelected(rubrique),
        );
      },
    );
  }
}
