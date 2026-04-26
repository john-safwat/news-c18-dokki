import 'package:flutter/material.dart';
import 'package:news_c18_dokki/core/base/base_view.dart';
import 'package:news_c18_dokki/core/di/di.dart';
import 'package:news_c18_dokki/core/di/service_locator.dart';
import 'package:news_c18_dokki/core/utils/extensions.dart';
import 'package:news_c18_dokki/data/api/news_api_client.dart';
import 'package:news_c18_dokki/data/data_source/impl/news_remote_datasource.dart';
import 'package:news_c18_dokki/data/mappers/news_mapper.dart';
import 'package:news_c18_dokki/data/models/category.dart';
import 'package:news_c18_dokki/data/repositroy/news_repository.dart';
import 'package:news_c18_dokki/domain/use_case/get_articles_use_case.dart';
import 'package:news_c18_dokki/domain/use_case/get_sources_use_case.dart';
import 'package:news_c18_dokki/presentation/home/taba/news_tab/news_tab_view_model.dart';
import 'package:news_c18_dokki/presentation/home/widgets/news_list.dart';
import 'package:provider/provider.dart';

class NewsTab extends StatefulWidget {
  final Category category;

  const NewsTab({required this.category, super.key});

  @override
  State<NewsTab> createState() => _NewsTabState();
}

class _NewsTabState extends BaseView<NewsTab , NewsTabViewModel> with SingleTickerProviderStateMixin {


  @override
  void initState() {
    super.initState();
    viewModel.category = widget.category;
    viewModel.loadSources();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: viewModel,
      child: Consumer<NewsTabViewModel>(
        builder: (context, viewModel, child) {
          if (viewModel.sourcesIsLoading) {
            return Center(child: CircularProgressIndicator());
          } else if (viewModel.sourcesErrorMessage != null) {
            return Center(child: Text(viewModel.sourcesErrorMessage!));
          } else {
            if (viewModel.sources.isEmpty) {
              return Center(child: Text("No sources found"));
            } else {
              return NewsList();
            }
          }
        },
      ),
    );
  }

  @override
  NewsTabViewModel createViewModel() {
    return getIt<NewsTabViewModel>();
  }
}
