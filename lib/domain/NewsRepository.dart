
import '../data/model/NewsModel.dart';

abstract class NewsRepository {
  Future<List<NewsModel>> getNews(String category);
}
