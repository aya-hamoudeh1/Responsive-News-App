import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

import '../model/article_data.dart';

class ArticleGridView extends StatelessWidget {
  final List<Article> articles;
  const ArticleGridView({super.key, required this.articles});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        int crossAxisCount = (constraints.maxWidth / 350).floor(); // 1 X ==> 2

        return MasonryGridView.count(
          padding: .all(16),
          crossAxisCount: crossAxisCount < 2 ? 2 : crossAxisCount,
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          itemCount: articles.length,
          itemBuilder: (context, index) {
            final article = articles[index];
            return Card(
              elevation: 2,
              clipBehavior: .antiAlias,
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Image.network(
                    article.imageUrl,
                    width: double.infinity,
                    fit: .cover,
                  ),
                  Padding(
                    padding: .all(12),
                    child: Column(
                      crossAxisAlignment: .start,
                      children: [
                        Text(
                          article.title,
                          style: TextStyle(fontSize: 18, fontWeight: .bold),
                        ),
                        SizedBox(height: 8),
                        Text(
                          article.description,
                          style: TextStyle(fontSize: 16),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
