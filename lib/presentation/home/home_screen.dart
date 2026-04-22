import 'package:flutter/material.dart';
import 'package:news_c18_dokki/core/base/base_view.dart';
import 'package:news_c18_dokki/core/providers/app_config_provider.dart';
import 'package:news_c18_dokki/presentation/home/home_screen_navigator.dart';
import 'package:news_c18_dokki/presentation/home/home_view_model.dart';
import 'package:news_c18_dokki/presentation/home/models/selected_tab.dart';
import 'package:news_c18_dokki/presentation/home/taba/home_tab.dart';
import 'package:news_c18_dokki/presentation/home/taba/news_tab/news_tab.dart';
import 'package:news_c18_dokki/presentation/home/widgets/home_drawer.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName = "/home";

  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends BaseView<HomeScreen, HomeViewModel>
    implements HomeScreenNavigator {
  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<AppConfigProvider>(context);
    return ChangeNotifierProvider.value(
      value: viewModel,
      child: Consumer<HomeViewModel>(
        builder: (context, viewModel, child) => Scaffold(
          appBar: AppBar(
            title: Text(viewModel.appBarTitle),
            actions: [
              IconButton(
                onPressed: () {
                  // todo navigate to search ui
                },
                icon: Icon(Icons.search),
              ),
            ],
          ),
          drawer: HomeDrawer(
            onHomePress: () {
              viewModel.changeSelectedCategory(null);
            },
          ),
          body: switch (viewModel.selectedTab) {
            SelectedTab.homeTab => HomeTab(
              onCategorySelected: (category) {
                viewModel.changeSelectedCategory(category);
              },
            ),
            SelectedTab.newsTab => NewsTab(
              category: viewModel.selectedCategory!,
            ),
          },
          floatingActionButton: FloatingActionButton(
            onPressed: () {
              provider.toggleTheme();
            },
            child: Icon(Icons.color_lens),
          ),
        ),
      ),
    );
  }

  @override
  void closeDrawer() {
    Navigator.pop(context);
  }

  @override
  HomeViewModel createViewModel() {
    return HomeViewModel();
  }
}
