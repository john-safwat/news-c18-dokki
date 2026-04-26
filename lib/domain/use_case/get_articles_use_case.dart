import 'package:injectable/injectable.dart';
import 'package:news_c18_dokki/domain/entity/article_entity.dart';
import 'package:news_c18_dokki/domain/repository/news_repository.dart';


@injectable
class GetArticlesUseCase {
  final NewsRepository repository;

  GetArticlesUseCase(this.repository);

  Future<List<ArticleEntity>> call(String sourceId) {
    return repository.getArticles(sourceId);
  }
}
