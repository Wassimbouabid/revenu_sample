import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/news_repository.dart';
import '../../domain/article.dart';
import 'article_detail_event.dart';
import 'article_detail_state.dart';

class ArticleDetailBloc extends Bloc<ArticleDetailEvent, ArticleDetailState> {
  ArticleDetailBloc({
    required NewsRepository repository,
    required Article article,
  }) : super(
          ArticleDetailState(
            article: article,
            related: repository.related(article),
          ),
        ) {
    on<ArticleDetailScrolled>(_onScrolled);
  }

  static const double expandedHeight = 300;

  static const double _toolbarHeight = 56;

  static const double titleRevealOffset = expandedHeight - _toolbarHeight - 24;

  void _onScrolled(
    ArticleDetailScrolled event,
    Emitter<ArticleDetailState> emit,
  ) {
    final shouldShow = event.offset > titleRevealOffset;
    if (shouldShow != state.showTitle) {
      emit(state.copyWith(showTitle: shouldShow));
    }
  }
}
