import 'dart:convert';
import 'dart:developer';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:kids_app/const/strings.dart';
import 'package:kids_app/model/Mycourses_model.dart';
import 'package:kids_app/model/category_model.dart';
import 'package:kids_app/model/profile_model.dart';
import 'package:kids_app/model/username_model.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../model/courses.dart';
import '../model/erorr.dart';

class UserService {
  late Dio dio;

  UserService() {
    dio = Dio(
      BaseOptions(
        baseUrl: Strings.baseUrl,
        connectTimeout: const Duration(seconds: 60),
        receiveTimeout: const Duration(seconds: 66),
        responseType: ResponseType.json,
        followRedirects: true,
      ),
    );
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          // Fetch the token dynamically before each request
          SharedPreferences prefs = await SharedPreferences.getInstance();
          String? token = prefs.getString('auth_token');

          if (token != null) {
            options.headers['Authorization'] = 'Bearer $token';
          } else {
            options.headers.remove('Authorization');
          }

          log('[REQUEST] → ${options.method} ${options.uri}');
          log('Headers: ${options.headers}');
          if (options.data != null) log('Body: ${options.data}');
          return handler.next(options);
        },
        onResponse: (response, handler) {
          log(
            '[RESPONSE] ← ${response.statusCode} ${response.requestOptions.uri}',
          );
          log('Response: ${jsonEncode(response.data)}');
          return handler.next(response);
        },
        onError: (DioException e, handler) {
          log('[ERROR] ❌ ${e.type} ${e.message}');
          if (e.response != null) {
            log('Status Code: ${e.response?.statusCode}');
            log('Error Body: ${jsonEncode(e.response?.data)}');
          }
          return handler.next(e);
        },
      ),
    );
  }

  Future<Either<ApiError, UsernameResponse>> getUsername() async {
    try {
      final response = await dio.get('/username');
      return Right(UsernameResponse.fromJson(response.data));
    } on DioException catch (dioErr) {
      final message =
          dioErr.response?.data['message'] ??
          dioErr.message ??
          'Dio network error';

      if (dioErr.type == DioExceptionType.unknown) {
        log('DioExceptionType.unknown: ${dioErr.message}');
        log('Possible Server Issue or Bad Response');
      }

      return Left(ApiError(message: message));
    } catch (e) {
      log('Error: $e');
      return Left(ApiError(message: 'Failed to parse course data: $e'));
    }
  }

  Future<Either<ApiError, ProfileResponse>> getprofile() async {
    try {
      final response = await dio.get('/my_profile');
      return Right(ProfileResponse.fromJson(response.data));
    } on DioException catch (dioErr) {
      final message =
          dioErr.response?.data['message'] ??
          dioErr.message ??
          'Dio network error';

      if (dioErr.type == DioExceptionType.unknown) {
        log('DioExceptionType.unknown: ${dioErr.message}');
        log('Possible Server Issue or Bad Response');
      }

      return Left(ApiError(message: message));
    } catch (e) {
      log('Error: $e');
      return Left(ApiError(message: 'Failed to parse course data: $e'));
    }
  }

  Future<Either<ApiError, CategoryResponse>> getCategory() async {
    try {
      final response = await dio.get('/getAllCategory');
      return Right(CategoryResponse.fromJson(response.data));
    } on DioException catch (dioErr) {
      final message =
          dioErr.response?.data['message'] ??
          dioErr.message ??
          'Dio network error';

      if (dioErr.type == DioExceptionType.unknown) {
        log('DioExceptionType.unknown: ${dioErr.message}');
        log('Possible Server Issue or Bad Response');
      }

      return Left(ApiError(message: message));
    } catch (e) {
      log('Error: $e');
      return Left(ApiError(message: 'Failed to parse course data: $e'));
    }
  }
}
