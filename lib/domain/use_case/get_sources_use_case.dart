import 'package:injectable/injectable.dart';
import 'package:news_c18_dokki/domain/entity/sources_entity.dart';
import 'package:news_c18_dokki/domain/repository/news_repository.dart';


@injectable
class GetSourcesUseCase{
  final NewsRepository _newsRepository;

  GetSourcesUseCase(this._newsRepository);

  Future<List<SourceEntity>> call(String categoryId) async {
    var response = await _newsRepository.getSources(categoryId);
    return response;
  }
}