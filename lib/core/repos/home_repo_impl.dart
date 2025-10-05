import 'package:dartz/dartz.dart';

import 'package:dio/dio.dart';
import 'package:news_app_rest_api/core/consts/constants.dart';

import 'package:news_app_rest_api/core/models/news_model.dart';
import 'package:news_app_rest_api/core/repos/home_repo.dart';
import 'package:news_app_rest_api/core/services/api_endpoints.dart';
import 'package:news_app_rest_api/core/services/dio_helper.dart';

import '../../../../core/errors/failures.dart';
// import '../models/book_model/book_model.dart';

// class HomeRepoImpl implements HomeRepo {
//   final DioHelper dioHelper;

//   HomeRepoImpl(this.dioHelper);
//   @override
//   Future<Either<Failure, NewsModel>> news() async {
//     try {
//       final data = await dioHelper.getRequest(
//         endPoint: ApiEndpoints.topHeadlinesEndpoint,
//         query: {"apiKey": AppConstants.newsApiKey, "country": "us"},
//       );

//       // final data = await DioHelper.getRequest(
//       //   endPoint: ApiEndpoints.topHeadlinesEndpoint,
//       //   query: {"apiKey": AppConstants.newsApiKey, "country": "us"},
//       // );
//       final NewsModel news = NewsModel.fromJson(data as Map<String, dynamic>);
//       //   List<NewsModel> books = [];
//       // for (Map<String, dynamic> item in data['articles']) {
//       //   books.add(NewsModel.fromJson(item));
//       // }

//       return right(news);
//     } catch (e) {
//       if (e is DioException) {
//         return left(ServerFailure.fromDioError(e));
//       }
//       return left(ServerFailure(e.toString()));
//     }
//   }
// }
class HomeRepoImpl implements HomeRepo {
  final DioHelper dioHelper;

  HomeRepoImpl(this.dioHelper);

  @override
  Future<Either<Failure, NewsModel>> news({
    int page = 1,
    required String sortBy,
  }) async {
    try {
      final data = await dioHelper.getRequest(
        endPoint: ApiEndpoints.everything,
        query: {
          "apiKey": AppConstants.newsApiKey,
          // "country": "us",
          "q": "bitcoin",
          "pageSize": "10",
          // "domains": "techcrunch.com",
          "page": page.toString(),
          "sortBy": sortBy,
        },
        //  headers: {"apiKey": AppConstants.newsApiKey},
      );

      final NewsModel news = NewsModel.fromJson(data);

      return right(news);
    } catch (e) {
      if (e is DioException) {
        return left(ServerFailure.fromDioError(e));
      }
      return left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, NewsModel>> topTrending() async {
    try {
      final data = await dioHelper.getRequest(
        endPoint: ApiEndpoints.topHeadlinesEndpoint,
        query: {'country': 'us'},
        headers: {"apiKey": AppConstants.newsApiKey},
      );

      final NewsModel news = NewsModel.fromJson(data);

      return right(news);
    } catch (e) {
      if (e is DioException) {
        return left(ServerFailure.fromDioError(e));
      }
      return left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, NewsModel>> searchNews(String query) async {
    try {
      final data = await dioHelper.getRequest(
        endPoint: ApiEndpoints.everything,
        query: {
          "q": query,
          "pageSize": "10",
          "apiKey": AppConstants.newsApiKey,
        },
      );

      final news = NewsModel.fromJson(data);
      return right(news);
    } on DioException catch (e) {
      return left(ServerFailure.fromDioError(e));
    } catch (e) {
      return left(ServerFailure(e.toString()));
    }
  }
}
