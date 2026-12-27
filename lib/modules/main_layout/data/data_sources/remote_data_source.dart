import 'package:dio/dio.dart';
import 'package:news_app/core/network/dio_service.dart';

abstract class RemoteDataSource {
  Future<Response> getNews(String source);

  Future<Response> getSources(String category);
}

class RemoteDataSourceImp extends RemoteDataSource {
  @override
  Future<Response> getNews(String source) {
    return DioService.dio.get(
      "everything", // endpoint
      queryParameters: {
        // querys
        "sources": source,
      },
    );
  }

  @override
  Future<Response> getSources(String category) {
    return DioService.dio.get(
      "top-headlines/sources", // endpoint
      queryParameters: {
        // querys
        "category": category,
      },
    );
  }
}
