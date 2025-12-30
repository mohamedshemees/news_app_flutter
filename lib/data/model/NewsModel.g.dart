// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'NewsModel.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NewsModel _$NewsModelFromJson(Map<String, dynamic> json) => NewsModel(
  title: json['title'] as String?,
  author: json['author'] as String?,
  content: json['content'] as String?,
  urlToImage: json['urlToImage'] as String?,
  publishedAt: json['publishedAt'] as String?,
);

Map<String, dynamic> _$NewsModelToJson(NewsModel instance) => <String, dynamic>{
  'title': instance.title,
  'author': instance.author,
  'content': instance.content,
  'urlToImage': instance.urlToImage,
  'publishedAt': instance.publishedAt,
};

ApiResponse _$ApiResponseFromJson(Map<String, dynamic> json) => ApiResponse(
  status: json['status'] as String,
  totalResults: (json['totalResults'] as num).toInt(),
  articles: (json['articles'] as List<dynamic>)
      .map((e) => NewsModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$ApiResponseToJson(ApiResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'totalResults': instance.totalResults,
      'articles': instance.articles,
    };
