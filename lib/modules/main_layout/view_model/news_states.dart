import 'package:news_app/core/models/category_model.dart';
import 'package:news_app/modules/main_layout/model/models/articles.dart';
import 'package:news_app/modules/main_layout/model/models/source_model.dart';

enum States { initial, loading , success, fail }

class NewsState {
  final CategoryModel? selectedCategory;
  final String? selectedSource ;

  final States sourcesState ;
  final List<Source>sources ; //// why added  ???  : to get access to sources even when the state changes to Loading / Success
  final String? sourceErrorMsg ;

  final States newsState ;
  final List<Article> news ;
  final String? newsErrorMsg ;

  const NewsState({
    this.selectedCategory,
    this.selectedSource,
    this.sourcesState = States.initial ,
    this.sources = const [] ,
    this.sourceErrorMsg,
    this.newsState = States.initial ,
    this.news = const [] ,
    this.newsErrorMsg,
  });

  NewsState copyWith({
    CategoryModel? selectedCategory ,
    String? selectedSource ,
    States? sourcesState ,
    List<Source>? sources ,
    String? sourceErrorMsg ,
    States? newsState ,
    List<Article>? news ,
    String? newsErrorMsg ,
  }) {
    return NewsState(
      selectedCategory : selectedCategory ?? this.selectedCategory ,
      selectedSource: selectedSource ?? this.selectedSource ,
      sourcesState:  sourcesState ?? this.sourcesState ,
      sources: sources ?? this.sources ,
      sourceErrorMsg: sourceErrorMsg ?? this.sourceErrorMsg , 
      newsState: newsState ?? this.newsState ,
      news: news ?? this.news ,
      newsErrorMsg: newsErrorMsg ?? this.newsErrorMsg
    );
  }
}

