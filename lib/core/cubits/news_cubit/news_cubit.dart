import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app_rest_api/core/errors/failures.dart';
import 'package:news_app_rest_api/core/models/news_model.dart';
import 'package:news_app_rest_api/core/repos/home_repo.dart';

part 'news_state.dart';

class NewsCubit extends Cubit<NewsState> {
  NewsCubit(this.homeRepo) : super(NewsInitial());

  final HomeRepo homeRepo;

  Future<void> fetchNews({int page = 1, required String sortBy}) async {
    emit(NewsLoading());

    Either<Failure, NewsModel> result = await homeRepo.news(
      page: page,
      sortBy: sortBy,
    );
    result.fold(
      (failure) {
        emit(NewsFailure(failure.errMessage));
      },
      (books) {
        emit(NewsSuccess(books));
      },
    );
  }

  Future<void> topTrending() async {
    emit(NewsLoading());
    Either<Failure, NewsModel> result = await homeRepo.topTrending();
    result.fold(
      (failure) {
        emit(NewsFailure(failure.errMessage));
      },
      (books) {
        emit(NewsSuccess(books));
      },
    );
  }

  /// بحث عن الأخبار عبر الكلمة المفتاحية (query)
  Future<void> searchNews(String query) async {
    emit(NewsLoading());

    final result = await homeRepo.searchNews(query);

    result.fold(
      (failure) => emit(NewsFailure(failure.errMessage)),
      (news) => emit(NewsSuccess(news)),
    );
  }
}
