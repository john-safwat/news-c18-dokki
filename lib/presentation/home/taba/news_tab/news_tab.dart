import 'package:flutter/material.dart';
import 'package:news_c18_dokki/data/models/category.dart';
import 'package:news_c18_dokki/presentation/home/taba/news_tab/news_tab_view_model.dart';
import 'package:news_c18_dokki/presentation/home/widgets/news_list.dart';
import 'package:provider/provider.dart';

class NewsTab extends StatefulWidget {
  final Category category;

  const NewsTab({required this.category, super.key});

  @override
  State<NewsTab> createState() => _NewsTabState();
}

class _NewsTabState extends State<NewsTab> with SingleTickerProviderStateMixin {
  late NewsTabViewModel newsTabViewModel = NewsTabViewModel(widget.category);

  @override
  void initState() {
    super.initState();
    newsTabViewModel.loadSources();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: newsTabViewModel,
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
}
