import 'package:flutter_test/flutter_test.dart';

import 'package:revenu_sample/features/news/data/news_repository.dart';

void main() {
  const repository = FakeNewsRepository();

  group('FakeNewsRepository', () {
    test('every article carries a non-empty body', () {
      final all = [
        repository.featured(),
        ...repository.highlights(),
        ...repository.latest(),
        ...repository.mostRead(),
      ];
      expect(all.every((a) => a.body.isNotEmpty), isTrue);
    });

    test('related excludes the article itself', () {
      final article = repository.latest().first;
      final related = repository.related(article);
      expect(related.any((a) => a.id == article.id), isFalse);
      expect(related.length, lessThanOrEqualTo(6));
    });

    test('related lists same-rubrique articles first', () {
      final article = repository.latest().first;
      final related = repository.related(article);
      final firstOtherCategory =
          related.indexWhere((a) => a.category != article.category);
      final lastSameCategory =
          related.lastIndexWhere((a) => a.category == article.category);
      if (firstOtherCategory != -1 && lastSameCategory != -1) {
        expect(lastSameCategory, lessThan(firstOtherCategory));
      }
    });

    test('publishedAt timestamps are in the past', () {
      final now = DateTime.now();
      final all = [...repository.latest(), ...repository.mostRead()];
      expect(all.every((a) => a.publishedAt.isBefore(now)), isTrue);
    });
  });
}
