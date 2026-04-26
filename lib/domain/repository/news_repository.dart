import 'package:news_c18_dokki/domain/entity/article_entity.dart';
import 'package:news_c18_dokki/domain/entity/sources_entity.dart';

abstract interface class NewsRepository {
  Future<List<SourceEntity>> getSources(String categoryId);

  Future<List<ArticleEntity>> getArticles(String sourceId);
}
