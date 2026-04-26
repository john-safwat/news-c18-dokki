import 'package:injectable/injectable.dart';
import 'package:news_c18_dokki/data/models/articles_response.dart';
import 'package:news_c18_dokki/data/models/sources_response.dart';
import 'package:news_c18_dokki/domain/entity/article_entity.dart';
import 'package:news_c18_dokki/domain/entity/sources_entity.dart';


@injectable
class NewsMapper {
  List<SourceEntity> mapSourceDTOsToSourceEntities(List<SourceDTO> sources) {
    return sources.map((e) => _mapSourceDTOToSourceEntity(e)).toList();
  }

  SourceEntity _mapSourceDTOToSourceEntity(SourceDTO source) {
    return SourceEntity(id: source.id ?? "", name: source.name ?? "");
  }

  List<ArticleEntity> mapArticleDTOsToArticleEntities(
    List<ArticleDTO> articles,
  ) {
    return articles.map((e) => _mapArticleDTOToArticleEntity(e)).toList();
  }

  ArticleEntity _mapArticleDTOToArticleEntity(ArticleDTO article) {
    return ArticleEntity(
      author: article.writer ?? "",
      title: article.title ?? "",
      description: article.description ?? "",
      url: article.url ?? "",
      urlToImage: article.urlToImage ?? "",
      publishedAt: article.publishedAt ?? "",
    );
  }
}
