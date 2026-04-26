import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:news_c18_dokki/core/base/base_view_model.dart';
import 'package:news_c18_dokki/data/models/category.dart';
import 'package:news_c18_dokki/domain/entity/article_entity.dart';
import 'package:news_c18_dokki/domain/entity/sources_entity.dart';
import 'package:news_c18_dokki/domain/use_case/get_articles_use_case.dart';
import 'package:news_c18_dokki/domain/use_case/get_sources_use_case.dart';

@injectable
class NewsTabViewModel extends BaseViewModel {

  final GetArticlesUseCase _getArticlesUseCase;
  final GetSourcesUseCase _getSourcesUseCase;

  NewsTabViewModel(this._getArticlesUseCase, this._getSourcesUseCase);


  late Category _category;
  set category(Category category) {
    _category = category;
  }

  List<SourceEntity> sources = [];
  String? sourcesErrorMessage;
  bool sourcesIsLoading = false;

  Future<void> loadSources() async {
    sourcesIsLoading = true;
    notifyListeners();
    try {
      var response = await _getSourcesUseCase(_category.id);
      sources = response;
      if (sources.isNotEmpty) loadArticles(0);
    } catch (e) {
      sourcesErrorMessage = e.toString();
    } finally {
      sourcesIsLoading = false;
      notifyListeners();
    }
  }

  List<ArticleEntity> articles = [];
  String? articlesErrorMessage;
  bool articlesIsLoading = false;

  Future<void> loadArticles(int index) async {
    var source = sources[index];
    articlesIsLoading = true;
    notifyListeners();
    try {
      var response = await _getArticlesUseCase(source.id);
      articles = response;
    } catch (e) {
      articlesErrorMessage = e.toString();
    } finally {
      articlesIsLoading = false;
      notifyListeners();
    }
  }
}
