// import 'dart:developer';

// import 'package:dio/dio.dart';

// import 'package:pretty_dio_logger/pretty_dio_logger.dart';

// class DioHelper {
//   static Dio? dio;

//   static initDio() {
//     dio ??= Dio(
//       BaseOptions(
//         baseUrl: ApiEndpoints.baseUrl,
//         receiveDataWhenStatusError: true,
//       ),
//     );

//     dio!.interceptors.add(PrettyDioLogger());
//   }

// static getRequest({
//   required String endPoint,
//   required Map<String, dynamic> query,
// }) async {
//   try {
//     Response response = await dio!.get(endPoint, queryParameters: query);

//     return response;
//   } catch (e) {
//     log(e.toString());
//   }
// }

// static postRequest({
//   required String endPoint,
//   required Map<String, dynamic> data,
// }) async {
//   try {
//     Response response = await dio!.post(endPoint, data: data);

//     return response;
//   } catch (e) {
//     log(e.toString());
//   }
// }
// }

import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:news_app_rest_api/core/services/api_endpoints.dart';

import 'package:pretty_dio_logger/pretty_dio_logger.dart';

class DioHelper {
  final Dio dio;

  DioHelper()
    : dio = Dio(
        BaseOptions(
          baseUrl: ApiEndpoints.baseUrl,
          receiveDataWhenStatusError: true,
          connectTimeout: const Duration(seconds: 100),
          receiveTimeout: const Duration(seconds: 100),
        ),
      ) {
    dio.interceptors.add(
      PrettyDioLogger(
        requestBody: true,
        requestHeader: true,
        responseBody: true,
        responseHeader: false,
        compact: true,
        maxWidth: 90,
      ),
    );
  }

  // Future<Map<String, dynamic>> getRequest({
  //   required String endPoint,
  //   Map<String, dynamic>? query,
  // }) async {
  //   try {
  //     final Response response = await dio.get(endPoint, queryParameters: query);
  //     return response.data as Map<String, dynamic>;
  //   } on DioException catch (e, s) {
  //     log("Dio GET error: ${e.message}", stackTrace: s);
  //     throw Exception(_handleDioError(e));
  //   }
  // }

  Future<Response> putRequest({
    required String endPoint,
    required Map<String, dynamic> data,
    // required Map<String, dynamic>? query,
  }) async {
    try {
      final Response response = await dio.put(endPoint, data: data);

      return response;
    } on DioException catch (e, s) {
      log("Dio put error: ${e.message}", stackTrace: s);
      throw Exception(_handleDioError(e));
    } catch (e) {
      rethrow;
    }
  }

  // Future<dynamic> getRequest({
  //   required String endPoint,
  //   Map<String, dynamic>? query,
  //   Map<String, dynamic>? headers,
  // }) async {
  //   try {
  //     Response response = await dio.get(
  //       endPoint,
  //       queryParameters: query,
  //       options: Options(headers: headers),
  //     );

  //     return response;
  //   } on DioException catch (e, s) {
  //     log("Dio get error: ${e.message}", stackTrace: s);
  //     throw Exception(_handleDioError(e));
  //   } catch (e) {
  //     log(e.toString());
  //   }
  // }
  Future<Map<String, dynamic>> getRequest({
    required String endPoint,
    Map<String, dynamic>? query,
    Map<String, dynamic>? headers,
  }) async {
    try {
      final response = await dio.get(
        endPoint,
        queryParameters: query,
        options: Options(headers: headers),
      );
      return response.data as Map<String, dynamic>;
    } on DioException catch (e, s) {
      log("Dio get error: ${e.message}", stackTrace: s);
      throw Exception(_handleDioError(e));
    } catch (e) {
      log(e.toString());
      rethrow;
    }
  }

  Future<Response> postRequest({
    required String endPoint,
    required Map<String, dynamic> data,
  }) async {
    try {
      Response response = await dio.post(endPoint, data: data);

      return response;
    } on DioException catch (e, s) {
      log("Dio POST error: ${e.message}", stackTrace: s);
      throw Exception(_handleDioError(e));
    } catch (e) {
      log(e.toString());
      rethrow;
    }
  }

  // Future<Map<String, dynamic>> postRequest({
  //   required String endPoint,
  //   Map<String, dynamic>? data,
  // }) async {
  //   try {
  //     final response = await dio.post(endPoint, data: data);
  //     return response.data as Map<String, dynamic>;
  // } on DioException catch (e, s) {
  //   log("Dio POST error: ${e.message}", stackTrace: s);
  //   throw Exception(_handleDioError(e));
  // }
  // }

  String _handleDioError(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
        return "Connection timeout";
      case DioExceptionType.sendTimeout:
        return "Send timeout";
      case DioExceptionType.receiveTimeout:
        return "Receive timeout";
      case DioExceptionType.badResponse:
        return "Received invalid status code: ${e.response?.statusCode}";
      case DioExceptionType.cancel:
        return "Request cancelled";
      default:
        return "Something went wrong: ${e.message}";
    }
  }
}
