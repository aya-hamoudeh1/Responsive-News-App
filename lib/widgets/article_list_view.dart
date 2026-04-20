import 'package:flutter/material.dart';
import 'package:responsive_session_example/article_data.dart';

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
          clipBehavior: Clip.antiAlias,
          child: Row(
            children: [
              Image.network(
                article.imageUrl,
                width: 120,
                height: 120,
                fit: BoxFit.cover,
              ),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.all(12),
                  child: Column(crossAxisAlignment: .start,
                    children: [
                      Text(
                        article.title,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        article.description,
                        style: Theme.of(context).textTheme.bodySmall,
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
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
