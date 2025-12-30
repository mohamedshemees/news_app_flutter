import 'package:json_annotation/json_annotation.dart';

part 'NewsModel.g.dart';

@JsonSerializable()
class NewsModel {
  final String? title;
  final String? author;
  final String? content;
  final String? urlToImage;
  final String? publishedAt;

  const NewsModel({
     this.title,
     this.author,
     this.content,
     this.urlToImage,
     this.publishedAt,
  });

  factory NewsModel.fromJson(Map<String, dynamic> json) =>
      _$NewsModelFromJson(json);

}

@JsonSerializable()
class ApiResponse {
  String status;
  int totalResults;
  List<NewsModel> articles;

  ApiResponse({
    required this.status,
    required this.totalResults,
    required this.articles,
  });

  factory ApiResponse.fromJson(Map<String, dynamic> json) =>
      _$ApiResponseFromJson(json);
}
