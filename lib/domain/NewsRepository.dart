
import '../data/model/NewsModel.dart';

abstract class NewsRepository {
  Future<List<NewsModel>> getNews({String query,required String category});
}
