import 'package:dartz/dartz.dart';

import 'package:news_app_rest_api/core/models/news_model.dart';

import '../../../../core/errors/failures.dart';
// import '../models/book_model/book_model.dart';

abstract class HomeRepo {
  Future<Either<Failure, NewsModel>> news({
    int page = 1,
    required String sortBy,
  });
  Future<Either<Failure, NewsModel>> topTrending();
  Future<Either<Failure, NewsModel>> searchNews(String query);
}
