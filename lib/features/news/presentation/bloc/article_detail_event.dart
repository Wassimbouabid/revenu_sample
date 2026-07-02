import 'package:equatable/equatable.dart';

sealed class ArticleDetailEvent extends Equatable {
  const ArticleDetailEvent();

  @override
  List<Object?> get props => const [];
}

final class ArticleDetailScrolled extends ArticleDetailEvent {
  const ArticleDetailScrolled(this.offset);

  final double offset;

  @override
  List<Object?> get props => [offset];
}
