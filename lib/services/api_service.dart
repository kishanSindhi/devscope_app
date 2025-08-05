import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:get/get.dart' hide Response, HttpHeaders;

enum DioMethod { post, get, put, delete }

class ApiService extends GetxService {
  String get baseUrl {
    return 'http://esptiles.imperoserver.in/api/API';
  }

  Future<Response> request(
    String endpoint,
    DioMethod method, {
    Map<String, dynamic>? param,
    String? contentType,
    formData,
  }) async {
    try {
      final dio = Dio(BaseOptions(headers: {"Content-Type": "application/json"}));
      switch (method) {
        case DioMethod.post:
          return dio.post(baseUrl + endpoint, data: param ?? formData);
        case DioMethod.get:
          return dio.get(baseUrl + endpoint, queryParameters: param);
        case DioMethod.put:
          return dio.put(endpoint, data: param ?? formData);
        case DioMethod.delete:
          return dio.delete(endpoint, data: param ?? formData);
      }
    } catch (e) {
      log("$e");
      throw Exception('Network error');
    }
  }
}
