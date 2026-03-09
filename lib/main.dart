import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news/news/view/widgets/news_details_screen.dart';
import 'package:news/settings/view/settings_provider.dart';
import 'package:news/shared/app_bloc_observer.dart';
import 'package:news/shared/app_theme.dart';
import 'package:news/home/view/screens/home_screen.dart';
import 'package:provider/provider.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import 'package:flutter_localizations/flutter_localizations.dart';

void main() {
  Bloc.observer = AppBlocObserver();
  runApp(
      ChangeNotifierProvider(
          create:(context) => settingsProvider(),
          child: NewsApp())
  );
}

class NewsApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    settingsProvider provider=Provider.of<settingsProvider>(context);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales:AppLocalizations.supportedLocales,
      locale: Locale(provider.languageCode),
      routes: {
        HomeScreen.routeName: (_) => HomeScreen(),
        newsDetailsSreen.roureName:(_) => newsDetailsSreen()
      },
      theme: AppTheme.lightTheme,
      themeMode: ThemeMode.light,
    );
  }
}
