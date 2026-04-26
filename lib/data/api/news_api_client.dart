import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:news_c18_dokki/data/models/articles_response.dart';
import 'package:news_c18_dokki/data/models/sources_response.dart';
import 'package:retrofit/retrofit.dart';

part 'news_api_client.g.dart';

@singleton
@RestApi(baseUrl: "https://newsapi.org/")
abstract class NewsApiClient {

  @factoryMethod
  factory NewsApiClient(Dio dio) = _NewsApiClient;

  @GET("v2/top-headlines/sources")
  Future<SourcesResponse> getSources(@Query("category") String categoryId);

  @GET("v2/top-headlines")
  Future<ArticlesResponse> getArticles(@Query("sources") String sourceId);
}
