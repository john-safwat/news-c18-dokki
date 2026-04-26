import 'package:injectable/injectable.dart';
import 'package:news_c18_dokki/data/data_source/contract/news_remote_datasource.dart';
import 'package:news_c18_dokki/data/data_source/impl/news_remote_datasource.dart';
import 'package:news_c18_dokki/data/mappers/news_mapper.dart';
import 'package:news_c18_dokki/domain/entity/article_entity.dart';
import 'package:news_c18_dokki/domain/entity/sources_entity.dart';
import 'package:news_c18_dokki/domain/repository/news_repository.dart';

@Injectable(as: NewsRepository)
class NewsRepositoryImpl implements NewsRepository {
  final NewsRemoteDatasource _remoteDatasource;
  final NewsMapper _newsMapper;

  const NewsRepositoryImpl(this._remoteDatasource, this._newsMapper);

  @override
  Future<List<SourceEntity>> getSources(String categoryId) async {
    try {
      var response = await _remoteDatasource.getSources(categoryId);
      return _newsMapper.mapSourceDTOsToSourceEntities(response);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<List<ArticleEntity>> getArticles(String sourceId) async {
    try {
      var response = await _remoteDatasource.getArticles(sourceId);
      return _newsMapper.mapArticleDTOsToArticleEntities(response);
    } catch (e) {
      rethrow;
    }
  }
}
