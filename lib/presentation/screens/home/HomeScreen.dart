import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:logger/logger.dart';

import '../../../data/ApiService.dart';
import '../../../data/model/NewsModel.dart';
import '../../../data/repository/NewsRepositoryImpl.dart';
import '../../../utils/categories.dart';
import '../../Colors.dart';
import 'components/article_card.dart';
import 'components/category_chip.dart';

class Homescreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<Homescreen> {
  final logger = Logger();
  final dio = Dio();
  late final ApiService apiService;
  late final NewsRepositoryImpl newsRepo;
  late Future<List<NewsModel>> newsFuture;

  @override
  void initState() {
    super.initState();
    dio.interceptors.add(
      LogInterceptor(responseBody: true, requestBody: true, logPrint: logger.i),
    );
    apiService = ApiService(dio);
    newsRepo = NewsRepositoryImpl(apiService);
    newsFuture = newsRepo.getNews("general");
  }

  void _onSelectCategory(String category) {
    setState(() {
      newsFuture = newsRepo.getNews(category);
    });
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<NewsModel>>
      (
      future: newsFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          logger.e(snapshot.error);
          return Center(child: Text("Error: \${snapshot.error}"));
        } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return Center(child: Text("No news found"));
        }

        final news = snapshot.data!;
        return CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                child: Row(
                  children: categories.map((category) {
                    return Padding(
                      padding: const EdgeInsets.only(right: 8.0),
                      child: CategoryChip(
                        category: category,
                        isSelected: true,
                        onTap: () {
                          _onSelectCategory(category);
                        },
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),

            SliverPadding(
              padding: EdgeInsets.symmetric(horizontal: 32, vertical: 8),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate((context, index) {
                  final item = news[index];
                  if (index == 0) {
                    return Padding(
                      padding: const EdgeInsets.only(top:8.0),
                      child: Column(
                        spacing: 8,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          news[0].urlToImage != null
                              ? ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.network(
                              fit: BoxFit.cover,
                              news[0].urlToImage!,
                              width: double.infinity,
                              height: 206,
                            ),
                          )
                              : Placeholder(
                            fallbackHeight: 80,
                            fallbackWidth: 112,
                          ),
                          Text(
                            news[0].title.toString(),
                            style: TextStyle(
                              fontFamily: "Inter",
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: TEXT_PRIMARY,
                            ),
                            overflow: TextOverflow.ellipsis,
                            maxLines: 2,
                          ),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                news[0].author.toString(),
                                style: TextStyle(
                                  fontFamily: "Inter",
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                  color: TEXT_SECONDARY,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                              Text(
                                " . ${news[0].publishedAt.toString()}",
                                style: TextStyle(
                                  fontFamily: "Inter",
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                  color: TEXT_SECONDARY,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  } else {
                    return ArticleCard(article: item);
                  }
                }, childCount: news.length),
              ),
            ),
          ],
        );
      },
    );
  }
}
