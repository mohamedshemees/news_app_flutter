import 'package:newsapp/data/model/NewsModel.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';
import 'package:dio/dio.dart';
part 'ApiService.g.dart';

@RestApi(baseUrl: 'https://newsapi.org/v2/')
abstract class ApiService {
  factory ApiService(Dio dio, {String? baseUrl}) = _ApiService;

  @GET('top-headlines')
  Future<ApiResponse> getNews({
    @Query("country") String country = "us",
    @Query("category") String category = "general",
    @Query("q") String query = "",
    @Query("apiKey")  String apiKey="3073b2b78ba34244ae0fdf2274943c87",
  });
}
