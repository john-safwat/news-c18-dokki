import 'package:injectable/injectable.dart';
import 'package:news_c18_dokki/data/api/news_api_client.dart';
import 'package:news_c18_dokki/data/data_source/contract/news_remote_datasource.dart';
import 'package:news_c18_dokki/data/models/articles_response.dart';
import 'package:news_c18_dokki/data/models/sources_response.dart';

@Injectable(as: NewsRemoteDatasource)
class NewsRemoteDatasourceImpl implements NewsRemoteDatasource {
  final NewsApiClient _apiClient;

  const NewsRemoteDatasourceImpl(this._apiClient);

  @override
  Future<List<SourceDTO>> getSources(String categoryId) async {
    try {
      var response = await _apiClient.getSources(categoryId);
      return response.sources ?? [];
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<List<ArticleDTO>> getArticles(String sourceId) async {
    try {
      var response = await _apiClient.getArticles(sourceId);
      return response.articles ?? [];
    } catch (e) {
      rethrow;
    }
  }
}
