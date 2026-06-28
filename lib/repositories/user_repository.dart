import 'package:dio/dio.dart';

import '../../models/user_model.dart';

class UserRepository {
  final Dio _dio;

  static const String _baseUrl = 'https://68700ccf7ca4d06b34b5d6f8.mockapi.io';
  static const int pageSize = 12;

  UserRepository()
    : _dio = Dio(
        BaseOptions(
          baseUrl: _baseUrl,
          connectTimeout: const Duration(seconds: 10),
          receiveTimeout: const Duration(seconds: 10),
        ),
      );

  Future<List<UserModel>> getUsers({required int page}) async {
    final response = await _dio.get(
      '/users',
      queryParameters: {'page': page, 'limit': pageSize},
    );

    final List data = response.data as List;
    return data
        .map((json) => UserModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }
}
