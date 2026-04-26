import 'package:news_c18_dokki/data/models/articles_response.dart';
import 'package:news_c18_dokki/data/models/sources_response.dart';

abstract interface class NewsRemoteDatasource {
  Future<List<SourceDTO>> getSources(String categoryId);

  Future<List<ArticleDTO>> getArticles(String sourceId);
}
