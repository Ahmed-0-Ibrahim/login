import 'package:dio/dio.dart';
import 'package:login/shared/network/end_points.dart';

class DioHelper {
  static late Dio dio;

  static init() {
    dio = Dio(BaseOptions(baseUrl: API));
  }

  static Future<Response> getData(
    String endPoint, {
    Map<String, dynamic>? query,
    String? token,
  }) async {
    dio.options.headers = {'Token': token};
    return await dio.get(endPoint, queryParameters: query);
  }

  static Future<Response> postData(
    String path, {
    required Map<String, dynamic> data,
    Map<String, dynamic>? query,
    String? token,
  }) async {
    dio.options.headers = {'Token': token};

    return await dio.post(path, queryParameters: query, data: data);
  }

  static Future<Response> deleteData(
    String path, {
    Map<String, dynamic>? query,
    String? token,
  }) async {
    dio.options.headers = {'Token': token};

    return await dio.delete(path, queryParameters: query);
  }

  static Future<Response> updateData(
    String path, {
    required Map<String, dynamic> data,
    Map<String, dynamic>? query,
    String? token,
  }) async {
    dio.options.headers = {'Token': token};

    return await dio.put(path, queryParameters: query, data: data);
  }
}
