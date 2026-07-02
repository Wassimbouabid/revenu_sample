import 'package:equatable/equatable.dart';

import '../../domain/news_category.dart';

sealed class HomeEvent extends Equatable {
  const HomeEvent();

  @override
  List<Object?> get props => const [];
}

final class HomeStarted extends HomeEvent {
  const HomeStarted();
}

final class HomeRefreshed extends HomeEvent {
  const HomeRefreshed();
}

final class HomeRubriqueSelected extends HomeEvent {
  const HomeRubriqueSelected(this.category);

  final NewsCategory? category;

  @override
  List<Object?> get props => [category];
}
