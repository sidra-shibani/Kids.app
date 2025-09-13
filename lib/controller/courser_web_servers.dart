import 'dart:convert';
import 'dart:developer';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:kids_app/const/strings.dart';
import 'package:kids_app/model/Mycourses_model.dart';
import 'package:kids_app/model/videos_model.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../model/courses.dart';
import '../model/erorr.dart';

class CoursesService {
  late Dio dio;

  CoursesService() {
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

  Future<Either<ApiError, CourseResponse>> getAllCourses() async {
    try {
      final response = await dio.get('/getAllActivecourses');
      return Right(CourseResponse.fromJson(response.data));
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

  Future<Either<ApiError, MyCoursesResponse>> getMyCourses() async {
    try {
      final response = await dio.get('/getMy-courses');
      return Right(MyCoursesResponse.fromJson(response.data));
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

  Future<Either<ApiError, VideoResponse>> getVideos(int courseId) async {
    try {
      final response = await dio.get('/show_videos_by_course/$courseId');
      log("Raw response: ${response.data}");
      return Right(VideoResponse.fromJson(response.data));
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
