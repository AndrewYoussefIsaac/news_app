import 'package:news_app/modules/main_layout/data/models/articles.dart';
import 'package:news_app/modules/main_layout/data/models/source_model.dart';

abstract class Repository {

  Future<List<Article>> getNews ( String source ) ;

  Future<List<Source>> getSources ( String category ) ;

}