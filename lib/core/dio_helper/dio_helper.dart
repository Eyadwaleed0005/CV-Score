import 'dart:io';
import 'package:cvscore/core/api/end_points.dart';
import 'package:dio/dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

class DioHelper {
  static final Dio dio = Dio();

  static void init() {
    dio.options.baseUrl = EndPoints.baseUrl;
    dio.options.connectTimeout = const Duration(minutes: 1);
    dio.options.receiveTimeout = const Duration(minutes: 1);
    dio.options.headers = {
      "Content-Type": "application/json",
    };

    dio.interceptors.clear();

    dio.interceptors.add(
      PrettyDioLogger(
        requestHeader: true,
        requestBody: true,
        responseBody: true,
        error: true,
        compact: true,
        maxWidth: 120,
      ),
    );
  }

  static Future<Response> getData({
    required String url,
    Map<String, dynamic>? query,
    Map<String, dynamic>? headers,
  }) async {
    return await dio.get(
      url,
      queryParameters: query,
      options: Options(headers: headers),
    );
  }

  static Future<Response> postData({
    required String url,
    dynamic data,
    Map<String, dynamic>? query,
    Map<String, dynamic>? headers,
    bool isFormData = false,
  }) async {
    dynamic requestData = data;
    Map<String, dynamic>? finalHeaders = headers;

    if (isFormData && data is Map<String, dynamic>) {
      requestData = FormData.fromMap(data);
      finalHeaders = {
        ...?headers,
        'Content-Type': 'multipart/form-data',
      };
    }

    return await dio.post(
      url,
      data: requestData,
      queryParameters: query,
      options: Options(headers: finalHeaders),
    );
  }

  static Future<Response> putData({
    required String url,
    dynamic data,
    Map<String, dynamic>? query,
    Map<String, dynamic>? headers,
  }) async {
    return await dio.put(
      url,
      data: data,
      queryParameters: query,
      options: Options(headers: headers),
    );
  }

  static Future<Response> patchData({
    required String url,
    dynamic data,
    Map<String, dynamic>? query,
    Map<String, dynamic>? headers,
  }) async {
    return await dio.patch(
      url,
      data: data,
      queryParameters: query,
      options: Options(headers: headers),
    );
  }

  static Future<Response> deleteData({
    required String url,
    dynamic data,
    Map<String, dynamic>? query,
    Map<String, dynamic>? headers,
  }) async {
    return await dio.delete(
      url,
      data: data,
      queryParameters: query,
      options: Options(headers: headers),
    );
  }

  static Future<Response> uploadFile({
    required String url,
    required File file,
    String fileFieldName = 'file',
    Map<String, dynamic>? data,
    Map<String, dynamic>? query,
    Map<String, dynamic>? headers,
  }) async {
    final fileName = file.path.split('/').last;

    final formData = FormData.fromMap({
      fileFieldName: await MultipartFile.fromFile(file.path, filename: fileName),
      ...?data,
    });

    return await dio.post(
      url,
      data: formData,
      queryParameters: query,
      options: Options(
        headers: headers,
        contentType: 'multipart/form-data',
      ),
    );
  }

  static Future<Response> uploadMultipleFiles({
    required String url,
    required List<File> files,
    String fileFieldName = 'files',
    Map<String, dynamic>? data,
    Map<String, dynamic>? query,
    Map<String, dynamic>? headers,
  }) async {
    final fileList = <MultipartFile>[];

    for (final file in files) {
      final fileName = file.path.split('/').last;
      fileList.add(await MultipartFile.fromFile(file.path, filename: fileName));
    }

    final formData = FormData.fromMap({
      fileFieldName: fileList,
      ...?data,
    });

    return await dio.post(
      url,
      data: formData,
      queryParameters: query,
      options: Options(
        headers: headers,
        contentType: 'multipart/form-data',
      ),
    );
  }
}
