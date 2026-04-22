import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:news_c18_dokki/core/utils/extensions.dart';
import 'package:news_c18_dokki/data/api/api_client.dart';
import 'package:news_c18_dokki/data/api/news_api_client.dart';
import 'package:news_c18_dokki/data/models/articles_response.dart';
import 'package:news_c18_dokki/data/models/sources_response.dart';
import 'package:news_c18_dokki/presentation/home/taba/news_tab/news_tab_view_model.dart';
import 'package:provider/provider.dart';

class NewsList extends StatefulWidget {
  const NewsList({super.key});

  @override
  State<NewsList> createState() => _NewsListState();
}

class _NewsListState extends State<NewsList> {
  @override
  Widget build(BuildContext context) {
    return Consumer<NewsTabViewModel>(
      builder: (context, viewModel, child) => Column(
        children: [
          DefaultTabController(
            length: viewModel.sources.length,
            child: TabBar(
              onTap: viewModel.loadArticles,
              tabs: viewModel.sources
                  .map(
                    (source) => Text(source.name ?? "").withVerticalPadding(16),
                  )
                  .toList(),
              isScrollable: true,

              dividerHeight: 0,
              tabAlignment: .start,
            ),
          ),
          Expanded(
            child: LayoutBuilder(
              builder: (_, _) {
                if (viewModel.articlesIsLoading) {
                  return Center(child: CircularProgressIndicator());
                } else if (viewModel.articlesErrorMessage != null) {
                  return Center(child: Text("Something went wrong"));
                } else {
                  var articles = viewModel.articles;
                  if (articles.isEmpty) {
                    return Center(child: Text("No articles found"));
                  } else {
                    return ListView.separated(
                      padding: .all(16),
                      itemBuilder: (_, index) {
                        var article = articles[index];
                        return Container(
                          padding: .all(16),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              width: 1,
                              color: context.colorScheme.primary,
                            ),
                          ),
                          child: Column(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: CachedNetworkImage(
                                  imageUrl: article.urlToImage ?? "",
                                  width: double.infinity,
                                  height: 200,
                                  fit: .cover,
                                  placeholder: (_, _) => Image.asset(
                                    "news_logo.png".getImagePath(context),
                                  ),
                                  imageBuilder: (context, imageProvider) =>
                                      Image(
                                        image: imageProvider,
                                        height: 200,
                                        fit: .cover,
                                      ),
                                  errorWidget: (context, url, error) =>
                                      Image.asset(
                                        "news_logo.png".getImagePath(context),
                                      ),
                                ),
                              ),
                              8.verticalSpace,
                              Text(
                                article.title ?? "",
                                style: context.textTheme.titleMedium,
                              ),
                              8.verticalSpace,
                              Row(
                                children: [
                                  Expanded(child: Text(article.author ?? "")),
                                  Text(
                                    DateFormat("yyyy-MM-dd").format(
                                      DateTime.parse(article.publishedAt ?? ""),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        );
                      },
                      separatorBuilder: (_, _) => 16.verticalSpace,
                      itemCount: articles.length,
                    );
                  }
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
