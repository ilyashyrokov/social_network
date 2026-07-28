import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class S3Repository {
  final Dio _dio = Dio();
  final String _baseUrl = 'https://internship-social-media.purrweb.net';
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  Future<String> uploadImage(File file, String category) async {
    final fileName = file.path.split('/').last;
    final extension = fileName.split('.').last.toLowerCase();
    final contentType = extension == 'jpg' || extension == 'jpeg'
        ? 'image/jpeg'
        : 'image/$extension';

    final token = await _storage.read(key: 'auth_token');
    final response = await _dio.get(
      '$_baseUrl/v1/aws/signed-url',
      queryParameters: {'fileName': fileName, 'fileCategory': category},
      options: Options(headers: {'Authorization': 'Bearer $token'}),
    );

    final signedUrl = response.data as String;

    await _dio.put(
      signedUrl,
      data: file.openRead(),
      options: Options(
        contentType: contentType,
        headers: {'Content-Length': file.lengthSync()},
      ),
    );
    final cleanUrl = signedUrl.split('?').first;
    return cleanUrl;
  }
}
