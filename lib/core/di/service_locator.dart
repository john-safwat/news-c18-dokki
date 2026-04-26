import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:news_c18_dokki/core/di/modules/network_provider.dart';
import 'package:news_c18_dokki/data/api/news_api_client.dart';
import 'package:news_c18_dokki/data/data_source/contract/news_remote_datasource.dart';
import 'package:news_c18_dokki/data/data_source/impl/news_remote_datasource.dart';
import 'package:news_c18_dokki/data/mappers/news_mapper.dart';
import 'package:news_c18_dokki/data/repositroy/news_repository.dart';
import 'package:news_c18_dokki/domain/repository/news_repository.dart';
import 'package:news_c18_dokki/domain/use_case/get_articles_use_case.dart';
import 'package:news_c18_dokki/domain/use_case/get_sources_use_case.dart';
import 'package:news_c18_dokki/presentation/home/taba/news_tab/news_tab_view_model.dart';

// final getIt = GetIt.instance;
//
// @override
// void configureDependencies(){
//
//   getIt.registerFactory<Dio>(()=> provideDio());
//   getIt.registerSingleton<NewsApiClient>(NewsApiClient(getIt()));
//   getIt.registerFactory<NewsRemoteDatasource>(()=> NewsRemoteDatasourceImpl(getIt()));
//   getIt.registerFactory<NewsMapper>(()=> NewsMapper());
//   getIt.registerFactory<NewsRepository>(()=> NewsRepositoryImpl(getIt(), getIt()));
//   getIt.registerFactory<GetSourcesUseCase>(()=>GetSourcesUseCase(getIt()));
//   getIt.registerFactory<GetArticlesUseCase>(()=>GetArticlesUseCase(getIt()));
//   getIt.registerFactory<NewsTabViewModel>(()=> NewsTabViewModel( getIt(), getIt()));
//
// }