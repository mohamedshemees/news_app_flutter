
import 'package:newsapp/domain/NewsRepository.dart';

import '../ApiService.dart';
import '../model/NewsModel.dart';

class NewsRepositoryImpl implements NewsRepository{
  final ApiService apiService;
  NewsRepositoryImpl(this.apiService);
  @override
  Future<List<NewsModel>> getNews(String category) async {
    var list = await apiService.getNews(category: category);
    return list.articles;
  }
}