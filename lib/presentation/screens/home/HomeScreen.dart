import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:logger/logger.dart';
import 'package:newsapp/presentation/screens/search/SearchResultScreen.dart';

import '../../../data/ApiService.dart';
import '../../../data/model/NewsModel.dart';
import '../../../data/repository/NewsRepositoryImpl.dart';
import '../../../utils/categories.dart';
import '../../Colors.dart';
import '../details/ArticleDetails.dart';
import 'components/article_card.dart';
import 'components/category_chip.dart';

class HomeScreen extends StatefulWidget {
  static const routeName = '/';

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final logger = Logger();
  final dio = Dio();
  var isSearching = false;
  var _category = categories[0];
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
    newsFuture = newsRepo.getNews(category: "general");
    _chipKeys = {for (var cat in categories) cat: GlobalKey()};
  }

  void _onSelectCategory(String category) {
    setState(() {
      _category = category;
      newsFuture = newsRepo.getNews(category: category);
    });
      final key = _chipKeys[category];
      if (key?.currentContext != null) {
        Scrollable.ensureVisible(
          key!.currentContext!,
          duration: const Duration(milliseconds: 350),
          alignment: 0.5,
          curve: Curves.easeInOut,
        );
      }
  }

  void _onSearchClicked() {
    setState(() {
      isSearching = !isSearching;
    });
  }

  void _onChangeQuery(String query) {
    setState(() {
      newsFuture = newsRepo.getNews(query: query, category: _category);
    });
  }

  final _scrollController = ScrollController();
  late final Map<String, GlobalKey> _chipKeys;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      body: SafeArea(
        top: false,
        child: Column(
          children: [
            !isSearching
                ? Container(
                    color: BRAND_BLUE_10,
                    padding: const EdgeInsetsDirectional.only(
                      start: 16.0,
                      end: 16.0,
                      top: 32,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Explore",
                          style: TextStyle(
                            fontFamily: "Inter",
                            fontSize: 32,
                            fontWeight: FontWeight.w600,
                            color: TEXT_PRIMARY,
                          ),
                        ),
                        SizedBox(width: 8),
                        GestureDetector(
                          onTap: _onSearchClicked,
                          child: Icon(
                            Icons.search_outlined,
                            size: 16.0,
                            color: TEXT_PRIMARY,
                          ),
                        ),
                      ],
                    ),
                  )
                : Padding(
                    padding: const EdgeInsets.only(
                      top: 56.0,
                      right: 16,
                      left: 16,
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: SearchBar(
                            padding: WidgetStateProperty.all(
                              const EdgeInsetsDirectional.only(
                                start: 8.0,
                                end: 16.0,
                                top: 6,
                                bottom: 6,
                              ),
                            ),
                            textStyle: WidgetStateProperty.all(
                              TextStyle(
                                fontFamily: "Inter",
                                fontSize: 17,
                                fontWeight: FontWeight.w400,
                                color: TEXT_PRIMARY,
                              ),
                            ),
                            constraints: const BoxConstraints(minHeight: 0),
                            trailing: [
                              Container(
                                width: 16,
                                height: 16,
                                decoration: BoxDecoration(
                                  color: Color(0xffCCCCCC),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Icon(
                                  Icons.close,
                                  size: 14.0,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                            shape: WidgetStateProperty.all(
                              RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                                side: BorderSide(color: BLUE5),
                              ),
                            ),
                            onSubmitted: ((query) => Navigator.pushNamed(
                              context,
                              SearchResultscreen.routeName,
                              arguments: SearchArgs(query, _category),
                            )),
                            onChanged: (query) => _onChangeQuery(query),
                            leading: Icon(
                              Icons.search_outlined,
                              size: 16.0,
                              color: TEXT_PRIMARY,
                            ),
                            hintText: "Search New by Keyword",
                          ),
                        ),
                        SizedBox(width: 16),
                        GestureDetector(
                          onTap: _onSearchClicked,
                          child: Text(
                            "Cancel",
                            style: TextStyle(
                              fontFamily: "Inter",
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: TEXT_LINK,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
            !isSearching
                ? Expanded(
                    child: Column(
                      children: [
                        SingleChildScrollView(
                          controller: _scrollController,
                          scrollDirection: Axis.horizontal,
                          padding: EdgeInsets.symmetric(
                            horizontal: 32,
                            vertical: 16,
                          ),
                          child: Row(
                            children: categories.map((category) {
                              return Padding(
                                padding: const EdgeInsets.only(
                                  right: 8.0,
                                ),
                                child: CategoryChip(
                                  key: _chipKeys[category],
                                  category: category,
                                  isSelected: category == _category,
                                  onTap: () {
                                    _onSelectCategory(category);
                                  },
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                        Expanded(
                          child: FutureBuilder<List<NewsModel>>(
                            future: newsFuture,
                            builder: (context, snapshot) {
                              if (snapshot.connectionState ==
                                  ConnectionState.waiting) {
                                return Center(child: CircularProgressIndicator());
                              } else if (snapshot.hasError) {
                                logger.e(snapshot.error);
                                return Center(
                                  child: Text("Error: \${snapshot.error}"),
                                );
                              } else if (!snapshot.hasData ||
                                  snapshot.data!.isEmpty) {
                                return Center(child: Text("No news found"));
                              }
                              final news = snapshot.data!;
                              return CustomScrollView(
                                slivers: [
                                  SliverPadding(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 32,
                                      vertical: 8,
                                    ),
                                    sliver: SliverList(
                                      delegate: SliverChildBuilderDelegate((
                                        context,
                                        index,
                                      ) {
                                        final item = news[index];
                                        if (index == 0) {
                                          return GestureDetector(
                                            onTap: () {
                                              Navigator.pushNamed(
                                                context,
                                                ArticleDetailsScreen.routeName,
                                                arguments: item,
                                              );
                                            },
                                            child: Padding(
                                              padding: const EdgeInsets.only(
                                                top: 8.0,
                                                bottom: 8.0,
                                              ),
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  news[0].urlToImage != null
                                                      ? ClipRRect(
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                8,
                                                              ),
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
                                                  const SizedBox(height: 8),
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
                                                  const SizedBox(height: 8),
                                                  Row(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment.center,
                                                    children: [
                                                      Text(
                                                        news[0].author.toString(),
                                                        style: TextStyle(
                                                          fontFamily: "Inter",
                                                          fontSize: 12,
                                                          fontWeight: FontWeight.w400,
                                                          color: TEXT_SECONDARY,
                                                        ),
                                                        overflow:
                                                            TextOverflow.ellipsis,
                                                      ),
                                                      Text(
                                                        " . ${news[0].publishedAt.toString()}",
                                                        style: TextStyle(
                                                          fontFamily: "Inter",
                                                          fontSize: 12,
                                                          fontWeight: FontWeight.w400,
                                                          color: TEXT_SECONDARY,
                                                        ),
                                                        overflow:
                                                            TextOverflow.ellipsis,
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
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
                          ),
                        ),
                      ],
                    ),
                  )
                : Container(),
          ],
        ),
      ),
    );
  }
}
