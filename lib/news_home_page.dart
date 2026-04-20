import 'package:flutter/material.dart';
import 'package:responsive_session_example/article_data.dart';
import 'package:responsive_session_example/widgets/app_drawer.dart';
import 'package:responsive_session_example/widgets/article_grid_view.dart';
import 'package:responsive_session_example/widgets/article_list_view.dart';

class NewsHomePage extends StatelessWidget {
  const NewsHomePage({super.key});
  @override
  Widget build(BuildContext context) {
    final List<Article> article = Article.dummyArticles;

    const double breakPoint = 600.0;

    return Scaffold(
      appBar: AppBar(title: Text("Today's News")),
      drawer: MediaQuery.of(context).size.width < breakPoint
          ? AppDrawer()
          : null,

      body: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          if (constraints.maxWidth > breakPoint) {
            // tablet / desktop
            return ArticleGridView(articles: article);
          } else {
            return ArticleListView(articles: article);
          }
        },
      ),
    );
  }
}
