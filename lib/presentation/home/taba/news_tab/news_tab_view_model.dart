import 'package:flutter/material.dart';
import 'package:news_c18_dokki/data/api/news_api_client.dart';
import 'package:news_c18_dokki/data/models/articles_response.dart';
import 'package:news_c18_dokki/data/models/category.dart';
import 'package:news_c18_dokki/data/models/sources_response.dart';

class NewsTabViewModel extends ChangeNotifier {
  final Category category;

  NewsTabViewModel(this.category);

  List<Sources> sources = [];
  String? sourcesErrorMessage;
  bool sourcesIsLoading = false;

  Future<void> loadSources() async {
    sourcesIsLoading = true;
    notifyListeners();
    try {
      var response = await NewsApiClient.instance.getSources(category.id);
      sources = response.sources ?? [];
      if (sources.isNotEmpty) loadArticles(0);
    } catch (e) {
      sourcesErrorMessage = e.toString();
    } finally {
      sourcesIsLoading = false;
      notifyListeners();
    }
  }

  List<Articles> articles = [];
  String? articlesErrorMessage;
  bool articlesIsLoading = false;

  Future<void> loadArticles(int index) async {
    var source = sources[index];
    articlesIsLoading = true;
    notifyListeners();
    try {
      var response = await NewsApiClient.instance.getArticles(source.id ?? "");
      articles = response.articles ?? [];
    } catch (e) {
      articlesErrorMessage = e.toString();
    } finally {
      articlesIsLoading = false;
      notifyListeners();
    }
  }
}
