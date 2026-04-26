import 'package:flutter/material.dart';
import 'package:news_c18_dokki/core/di/di.dart';
import 'package:news_c18_dokki/core/providers/app_config_provider.dart';
import 'package:news_c18_dokki/core/theme/app_colors.dart';
import 'package:news_c18_dokki/core/theme/theme.dart';
import 'package:news_c18_dokki/presentation/home/home_screen.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies();
  runApp(MyApp());
  var name = getIt<SharedPreferences>().getInt("key");
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AppConfigProvider(),
      child: Consumer<AppConfigProvider>(
        builder: (context, provider, child) => MaterialApp(
          theme: AppTheme(LightAppColors()).theme,
          darkTheme: AppTheme(DarkAppColors()).theme,
          themeMode: provider.themeMode,
          routes: {
            HomeScreen.routeName :(_)=> HomeScreen(),
          },
          initialRoute: HomeScreen.routeName,
        ),
      ),
    );
  }
}
