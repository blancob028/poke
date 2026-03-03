import 'dart:developer' show log;

import 'package:poke/src/core/constants/app_environment.dart';
import 'package:get/get.dart' hide Response;
import 'package:dio/dio.dart';

class ApiService extends GetxService {
  late Dio _dio;

  Future<ApiService> init() async {
    try {
      /// Instancia general
      _dio = Dio(
        BaseOptions(
          baseUrl: AppEnvironment.apiPoke,
          connectTimeout: const Duration(seconds: 50),
          receiveTimeout: const Duration(seconds: 50),
        ),
      );

      log("Initialized", name: "Api_Service");
    } catch (e) {
      log("Error initializing: $e", name: "Api_Service");
    }

    return this;
  }

  Future<Response> get(String path, {Map<String, dynamic>? queryParameters}) async {
    return await _dio.get(path, queryParameters: queryParameters);
  }

  Future<Response> post(String path, {Map<String, dynamic>? data}) async {
    return await _dio.post(path, data: data);
  }

  Future<Response> put(String path, {Map<String, dynamic>? data}) async {
    return await _dio.put(path, data: data);
  }
}
