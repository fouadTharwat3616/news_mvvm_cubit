import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news/news/data/data_source/news_api_data_source.dart';
import 'package:news/news/view/widgets/news_item.dart';
import 'package:news/news/view_model/news_states.dart';
import 'package:news/news/view_model/news_view_model.dart';
import 'package:news/shared/app_theme.dart';

class SearchView extends SearchDelegate {
  @override
  List<Widget>? buildActions(BuildContext context) {}

  @override
  Widget? buildLeading(BuildContext context) {}

  @override
  Widget buildResults(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.whiteColor,
        image: const DecorationImage(
          image: AssetImage('assets/images/pattern.png'),
          fit: BoxFit.cover,
        ),
      ),
      child:query.isEmpty ? Center(child: Text('Enter anyThing',style: TextStyle(color: AppTheme.primaryColor),))
          : FutureBuilder(
        future: NewsAPIDataSource.searchNews(query),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator(color: AppTheme.primaryColor));
          } else if (snapshot.hasError) {
            return const Center(child: Text('Something went wrong!'));
          } else {
            final news = snapshot.data?.news;
            return ListView.builder(
              itemBuilder: (context, index) => NewsItem(news![index]),
              itemCount: news?.length,
            );          }

        },
      ),
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.whiteColor,
        image: const DecorationImage(
          image: AssetImage('assets/images/pattern.png'),
          fit: BoxFit.cover,
        ),
      ),
      child:query.isEmpty ? Center(child: Text('Enter anyThing',style: TextStyle(color: AppTheme.primaryColor),))
          : FutureBuilder(
        future: NewsAPIDataSource.searchNews(query),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator(color: AppTheme.primaryColor));
          } else if (snapshot.hasError) {
            return const Center(child: Text('Something went wrong!'));
          } else {
            final news = snapshot.data?.news;
            return ListView.builder(
              itemBuilder: (context, index) => NewsItem(news![index]),
              itemCount: news?.length,
            );          }

        },
      ),
    );
  }
}
