import 'package:flutter/material.dart';
import 'package:responsive_session_example/model/article_data.dart';

class ArticleListView extends StatelessWidget {
  final List<Article> articles;
  const ArticleListView({super.key, required this.articles});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: articles.length,
      itemBuilder: (context, index) {
        final article = articles[index];
        return Card(
          margin: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          elevation: 2,
          clipBehavior: .antiAlias,
          child: Row(
            children: [
              Image.network(
                article.imageUrl,
                width: 120,
                height: 120,
                fit: .cover,
              ),
              Expanded(
                child: Padding(
                  padding: .all(12),
                  child: Column(
                    crossAxisAlignment: .start,
                    children: [
                      Text(
                        article.title,
                        style: TextStyle(fontSize: 18, fontWeight: .bold),
                      ),
                      SizedBox(height: 8,),
                      Text(
                        article.description,
                        style: TextStyle(fontSize: 16),
                        maxLines: 3,
                        overflow: .ellipsis,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
