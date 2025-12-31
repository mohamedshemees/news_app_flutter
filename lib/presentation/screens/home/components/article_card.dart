import 'package:flutter/material.dart';
import 'package:newsapp/data/model/NewsModel.dart';
import 'package:newsapp/presentation/Colors.dart';

import '../../details/ArticleDetails.dart';

class ArticleCard extends StatelessWidget {
  final NewsModel article;

  const ArticleCard({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap:() {
        Navigator.pushNamed(
            context,
            ArticleDetailsScreen.routeName,
            arguments: article
        );
      }
      ,
      child: Padding(
        padding: const EdgeInsets.only(top:8.0),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    article.title.toString(),
                    style: const TextStyle(
                      fontFamily: "Inter",
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: TEXT_PRIMARY,
                    ),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 2,
                  ),
                  const SizedBox(height: 8),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Text(
                          "${article.author??"Unknown Author"} . ${article.publishedAt.toString()}",
                          style: const TextStyle(
                            fontFamily: "Inter",
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            color: TEXT_SECONDARY,
                          ),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 2,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            article.urlToImage != null
                ? ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(
                      fit: BoxFit.cover,
                      article.urlToImage!,
                      width: 112,
                      height: 80,
                    ),
                  )
                : const Placeholder(fallbackHeight: 80, fallbackWidth: 112),
          ],
        ),
      ),
    );
  }
}
