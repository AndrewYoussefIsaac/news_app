import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/models/category_model.dart';
import 'package:news_app/modules/main_layout/data/repository/repository.dart';
import 'package:news_app/modules/main_layout/data/repository/repository_imp.dart';
import 'package:news_app/modules/main_layout/presentation/view_model/news_states.dart';

class NewsCubit extends Cubit<NewsState> {
  NewsCubit() : super( const NewsState() );

  Repository repository = RepositoryImp() ;

  void goHome() {
    emit( const NewsState() );
  }

  void updateSelectedCategory(CategoryModel newCategory) {
    emit(
      state.copyWith(
        selectedCategory: newCategory,
        sourcesState: States.loading,
        newsState: States.loading,
      ),
    );
    getSources();
  }

  Future<void> getSources() async {
    try {
      final sources = await repository.getSources(state.selectedCategory!.id);
      if (sources.isNotEmpty) {
        emit(
          state.copyWith(
            sourcesState: States.success , 
            sources: sources
          )
        );
        updateSelectedSource(sources[0].id);
      } else {
        emit(
          state.copyWith(
            sourcesState: States.success , 
            sources: [] ,
            newsState: States.success ,
            news: [] ,
          )
        );
      }
    } catch (e) {
      emit(
        state.copyWith(
          sourcesState: States.fail,
          sourceErrorMsg: e.toString(),
        ),
      );
    }
  }

  void updateSelectedSource(String id) {
    if (state.selectedSource == id) return;
    emit( state.copyWith( selectedSource: id ) );
    getNews();
  }

  Future<void> getNews() async {
    try {
      final sourceId = state.selectedSource ;
      emit( state.copyWith( newsState: States.loading ) );
      final news = await repository.getNews(state.selectedSource!);
      if ( isClosed || state.selectedSource != sourceId ) {
        return ;
      }
      emit( 
        state.copyWith(
          newsState: States.success ,
          news: news ,
        )
      ) ;
    } catch (e) {
      emit(
        state.copyWith(
          newsState: States.fail ,
          newsErrorMsg: e.toString() ,
        )
      );
    }
  }
}
