import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';


@module
abstract class NetworkProvider {

  @lazySingleton
  Dio provideDio() {
    Dio dio = Dio();
    dio.options = BaseOptions(
      baseUrl: "https://newsapi.org/",
      receiveTimeout: Duration(seconds: 60),
      connectTimeout: Duration(seconds: 60),
      sendTimeout: Duration(seconds: 60),
    );
    dio.options.headers = {
      "Content-Type": "application/json",
      "Accept": "application/json",
      "Authorization": "Bearer 2c58c6392813448996cbedf8b2cd9b2e",
    };
    dio.interceptors.add(
      PrettyDioLogger(
        requestHeader: true,
        requestBody: true,
        responseBody: true,
        responseHeader: false,
        error: true,
        maxWidth: 140,
        enabled: kDebugMode,
      ),
    );
    return dio;
  }


}