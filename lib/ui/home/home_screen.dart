import 'package:flutter/material.dart';
import 'package:news_c18_dokki/core/providers/app_config_provider.dart';
import 'package:news_c18_dokki/data/api/api_client.dart';
import 'package:news_c18_dokki/data/models/category.dart';
import 'package:news_c18_dokki/ui/home/taba/home_tab.dart';
import 'package:news_c18_dokki/ui/home/taba/news_tab.dart';
import 'package:news_c18_dokki/ui/home/widgets/home_drawer.dart'
    show HomeDrawer;
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName = "/home";

  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Category? selectedCategory;

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<AppConfigProvider>(context);
    return PopScope(
      onPopInvokedWithResult: (_, _) {
        setState(() {
          selectedCategory = null;
        });
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            selectedCategory == null ? "home" : selectedCategory?.name ?? "",
          ),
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
            setState(() {
              selectedCategory = null;
            });
          },
        ),
        body: selectedCategory == null
            ? HomeTab(
                onCategorySelected: (category) {
                  setState(() {
                    selectedCategory = category;
                  });
                },
              )
            : NewsTab(category: selectedCategory!),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            provider.toggleTheme();
          },
          child: Icon(Icons.color_lens),
        ),
      ),
    );
  }
}
