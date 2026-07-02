import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/feedback.dart';
import '../../../core/widgets/article_thumbnail.dart';
import '../../../core/widgets/category_tag.dart';
import '../../../core/widgets/horizontal_list_section.dart';
import '../../../core/widgets/premium_badge.dart';
import '../../../core/widgets/section_header.dart';
import '../data/news_repository.dart';
import '../domain/article.dart';
import 'bloc/article_detail_bloc.dart';
import 'bloc/article_detail_event.dart';
import 'bloc/article_detail_state.dart';
import 'news_navigation.dart';
import 'widgets/article_hero_tag.dart';
import 'widgets/article_meta.dart';
import 'widgets/related_article_card.dart';

part 'article_detail/article_detail_view.dart';
part 'article_detail/detail_header.dart';
part 'article_detail/detail_body.dart';
part 'article_detail/related_section.dart';
part 'article_detail/premium_body.dart';
part 'article_detail/premium_paywall.dart';

class ArticleDetailPage extends StatelessWidget {
  const ArticleDetailPage({required this.article, super.key});

  final Article article;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ArticleDetailBloc(
        repository: context.read<NewsRepository>(),
        article: article,
      ),
      child: const _ArticleDetailView(),
    );
  }
}
