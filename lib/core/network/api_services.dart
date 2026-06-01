import 'package:dio/dio.dart';

import 'api_exceptions.dart';
import 'dio_client.dart';

class ApiService {
  final DioClient _dioClient = DioClient();

  /// CRUD METHODS

  /// get
  Future<dynamic> get(String endPoint) async {
    try {
      final response = await _dioClient.dio.get(endPoint);
      return response.data;
    } on DioException catch (e) {
      throw ApiExceptions.handleError(e);
    }
  }

  /// post
  Future<dynamic> post(
    String endPoint,
    dynamic body, {
    bool formData = false,
  }) async {
    try {
      final response = await _dioClient.dio.post(
        endPoint,
        data: formData ? FormData.fromMap(body) : body,
      );

      return response.data;
    } on DioException catch (e) {
      throw ApiExceptions.handleError(e);
    }
  }

  /// put || update
  Future<dynamic> put(
    String endPoint,
    dynamic body, {
    bool formData = false,
  }) async {
    try {
      final response = await _dioClient.dio.put(
        endPoint,
        data: formData ? FormData.fromMap(body) : body,
      );
      return response.data;
    } on DioException catch (e) {
      throw ApiExceptions.handleError(e);
    }
  }

  /// delete
  Future<dynamic> delete(
    String endPoint,
    dynamic body, {
    bool formData = false,
  }) async {
    try {
      final response = await _dioClient.dio.delete(
        endPoint,
        data: formData ? FormData.fromMap(body) : body,
      );
      return response.data;
    } on DioException catch (e) {
      throw ApiExceptions.handleError(e);
    }
  }
}
