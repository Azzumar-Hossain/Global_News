import 'package:flutter_bloc/flutter_bloc.dart';
import 'news_event.dart';
import 'news_state.dart';
import '../../data/repository/news_repository.dart';

class NewsBloc extends Bloc<NewsEvent, NewsState> {
  final NewsRepository repository;

  NewsBloc(this.repository) : super(NewsInitial()) {
    // default fetch
    on<FetchNews>((event, emit) async {
      emit(NewsLoading());
      try {
        final articles = await repository.fetchTopHeadlines();
        emit(NewsLoaded(articles));
      } catch (e) {
        emit(NewsError(e.toString()));
      }
    });

    // category fetch
    on<FetchNewsByCategory>((event, emit) async {
      emit(NewsLoading());
      try {
        final articles = await repository.fetchTopHeadlines(
          category: event.category.toLowerCase(),
        );
        emit(NewsLoaded(articles));
      } catch (e) {
        emit(NewsError(e.toString()));
      }
    });
  }
}
