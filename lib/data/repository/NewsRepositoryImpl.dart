
import 'dart:core';

import 'package:intl/intl.dart';
import 'package:newsapp/domain/NewsRepository.dart';

import '../ApiService.dart';
import '../model/NewsModel.dart';

class NewsRepositoryImpl implements NewsRepository{
  final ApiService apiService;
  NewsRepositoryImpl(this.apiService);
  @override
  Future<List<NewsModel>> getNews({String query="",  required String category}) async {
    var list = await apiService.getNews(query: query, category: category);
    return list.articles.map((newsModel)=> NewsModel(
      title: newsModel.title,
      urlToImage: newsModel.urlToImage,
      publishedAt: newsModel.publishedAt?.formatted()?? " ",
      content: newsModel.content,
      author: newsModel.author
    )).toList();
  }
}
extension DateFormatting on String {
  String formatted() {
    final parsedDate = DateTime.parse(this);
    return DateFormat('MMM d, yyyy').format(parsedDate.toLocal());
  }
}