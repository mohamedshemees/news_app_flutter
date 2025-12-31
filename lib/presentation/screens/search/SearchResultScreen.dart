import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:logger/logger.dart';

import '../../../data/ApiService.dart';
import '../../../data/model/NewsModel.dart';
import '../../../data/repository/NewsRepositoryImpl.dart';
import '../../Colors.dart';
import '../home/components/article_card.dart';

class SearchResultscreen extends StatefulWidget {
  static final routeName = '/search_result';

  @override
  _SearchScreenState createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchResultscreen> {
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
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final args = ModalRoute.of(context)!.settings.arguments as SearchArgs;

      setState(() {
        newsFuture = newsRepo.getNews(
          query: args.query,
          category: args.category,
        );
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Align(
          alignment: Alignment.center,
          child: Text(
            'Search Result',
            style: TextStyle(
              color: TEXT_PRIMARY,
              fontSize: 18.0,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
      body: Center(
        child: FutureBuilder<List<NewsModel>>(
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
                SliverToBoxAdapter(),

                SliverPadding(
                  padding: EdgeInsets.symmetric(horizontal: 32, vertical: 8),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate((context, index) {
                      final item = news[index];
                      return ArticleCard(article: item);
                    }, childCount: news.length),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class SearchArgs {
  String query;
  String category;

  SearchArgs(this.query, this.category);
}
