import 'package:flutter/material.dart';
import 'package:newsapp/data/model/NewsModel.dart';

import '../../Colors.dart';

class ArticleDetailsScreen extends StatelessWidget {
  const ArticleDetailsScreen({super.key});

  static const routeName = '/articledetails';

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as NewsModel;

    return Scaffold(
      body: Stack(
        children: [
          Image.network(
            args.urlToImage ?? "",
            height: 316,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          Container(
            margin: EdgeInsetsDirectional.only(top: 270),
            decoration: BoxDecoration(
              color: BG_PRIMARY,
              borderRadius: BorderRadius.circular(32),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 32),
              child: Column(
                spacing: 16,
                children: [
                  Text(
                    args.title.toString(),
                    style: const TextStyle(
                      fontFamily: "Inter",
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: TEXT_PRIMARY,
                    ),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 2,
                  ),
                  Text(
                    "${args.author} . ${args.publishedAt.toString()}",
                    style: const TextStyle(
                      fontFamily: "Inter",
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: TEXT_SECONDARY,
                    ),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 2,
                  ),
                  SizedBox(height: 8.0),
                  Text(
                    args.content.toString(),
                    style: const TextStyle(
                      fontFamily: "Inter",
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: TEXT_PRIMARY,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
