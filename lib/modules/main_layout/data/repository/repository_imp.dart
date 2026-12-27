import 'package:dio/dio.dart';
import 'package:news_app/modules/main_layout/data/data_sources/remote_data_source.dart';
import 'package:news_app/modules/main_layout/data/models/articles.dart';
import 'package:news_app/modules/main_layout/data/models/source_model.dart';
import 'package:news_app/modules/main_layout/data/repository/repository.dart';

class RepositoryImp extends Repository {

  RemoteDataSource remoteDataSourceImp = RemoteDataSourceImp() ;

  @override
  Future<List<Article>> getNews(String source) async {
    try {
      var response = await remoteDataSourceImp.getNews(source) ;
      if ( response.statusCode == 200 ) {  // successful connection
        NewsResponse newsResponse =  NewsResponse.fromJson( response.data ) ; // convert received JSON data to our model
        return newsResponse.articles ;
      } else {
        throw "something went wrong" ;
      }
    } on DioException catch(e){
      final data = e.response?.data;
      throw (data is Map ? data["message"] : null) ?? "something went wrong" ;
    } catch (e) {
      rethrow ;
    }
  }

  @override
  Future<List<Source>> getSources(String category) async {
    try {
      var response = await remoteDataSourceImp.getSources(category) ;
      if ( response.statusCode == 200 ) {  // successful connection
        SourceResponse sourceResponse =  SourceResponse.fromJson( response.data ) ; // convert received JSON data to our model
        return sourceResponse.sources ;
      } else {
        throw "something went wrong" ;
      }
    } on DioException catch(e){
      final data = e.response?.data;
      throw (data is Map ? data["message"] : null) ?? "something went wrong" ;
    } catch (e) {
      rethrow ;
    }

  }
  
}