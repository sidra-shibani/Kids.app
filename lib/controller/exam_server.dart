import 'dart:convert';
import 'dart:developer';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:kids_app/const/strings.dart';
import 'package:kids_app/model/Mycourses_model.dart';
import 'package:kids_app/model/answer_model.dart';
import 'package:kids_app/model/base_response.dart';
import 'package:kids_app/model/exam_model.dart';
import 'package:kids_app/model/exam_result_model.dart';
import 'package:kids_app/model/project_submit_model.dart';
import 'package:kids_app/model/videos_model.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../model/courses.dart';
import '../model/erorr.dart';

class ExamServer {
  late Dio dio;

  ExamServer() {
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

  Future<Either<ApiError, ExamResponse>> getExam(int courseId) async {
    try {
      final response = await dio.get('/show_exam_by_course/$courseId');
      log("Raw response: ${response.data}");
      return Right(ExamResponse.fromJson(response.data));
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

  Future<Either<ApiError, BaseResponse>> answer(
    AnswerModelResponse model,
  ) async {
    try {
      final response = await dio.post(
        '/store_exam_answer',
        data: model.toJson(),
      );

      print('Status Code: ${response.statusCode}');
      print('Response Body: ${response.data}');

      return Right(BaseResponse.fromJson(response.data));
    } on DioException catch (dioErr) {
      final message =
          dioErr.response?.data['message'] ??
          dioErr.message ??
          'Dio network error';

      if (dioErr.type == DioExceptionType.unknown) {
        print('DioExceptionType.unknown: ${dioErr.message}');
      }

      return Left(ApiError(message: message));
    } catch (e) {
      log('Error: $e');
      return Left(ApiError(message: 'Failed to parse course data: $e'));
    }
  }

  Future<Either<ApiError, BaseResponse>> projectSubmit(
    ProjectSubmitRequestBody model,
  ) async {
    try {
      final response = await dio.post('/submit_project_answer', data: model);

      print('Status Code: ${response.statusCode}');
      print('Response Body: ${response.data}');

      return Right(BaseResponse.fromJson(response.data));
    } on DioException catch (dioErr) {
      final message =
          dioErr.response?.data['message'] ??
          dioErr.message ??
          'Dio network error';

      if (dioErr.type == DioExceptionType.unknown) {
        print('DioExceptionType.unknown: ${dioErr.message}');
      }

      return Left(ApiError(message: message));
    } catch (e) {
      log('Error: $e');
      return Left(ApiError(message: 'Failed to parse course data: $e'));
    }
  }

  Future<Either<ApiError, ExamResultResponse>> getExamResult(int examId) async {
    try {
      final response = await dio.get('/get_exam_result/$examId');
      log("Raw response: ${response.data}");
      return Right(ExamResultResponse.fromJson(response.data));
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
