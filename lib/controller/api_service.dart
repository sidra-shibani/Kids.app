import 'dart:convert';
import 'dart:developer';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:kids_app/const/strings.dart';
import 'package:kids_app/helpers/core/SharedPreferencesHelper.dart';
import 'package:kids_app/model/erorr.dart';
import 'package:kids_app/model/login_model.dart';
import 'package:kids_app/model/pin_code_model.dart';
import 'package:kids_app/model/register_model.dart';
import 'package:kids_app/model/username_model.dart';
import 'dart:convert';
import 'dart:io';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:kids_app/const/strings.dart';
import 'package:kids_app/helpers/core/SharedPreferencesHelper.dart';
import 'package:kids_app/model/erorr.dart';
import 'package:kids_app/model/login_model.dart';
import 'package:kids_app/model/username_model.dart';

class AuthService {
  late Dio dio;

  AuthService() {
    dio = Dio(
      BaseOptions(
        baseUrl: Strings.baseUrl,
        connectTimeout: const Duration(seconds: 60),
        receiveTimeout: const Duration(seconds: 66),
        responseType: ResponseType.json,
        followRedirects: true,
        headers: {
          "Accept": "application/json",
          "Content-Type": "application/json",
        },
      ),
    );

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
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

  Future<Either<ApiError, UserResponse>> login(
    String email,
    String password,
  ) async {
    final loginRequest = {'login': email, 'password': password};
    log('Sending login request: $loginRequest');
    try {
      final response = await dio.post(
        '/sign_in',
        data: json.encode(loginRequest),
      );

      print('Status Code: ${response.statusCode}');
      return Right(UserResponse.fromJson(response.data));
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
    } on SocketException catch (e) {
      print('Connection error during login: $e');
      print('Status code not available (connection refused or network issue)');
      return Left(
        ApiError(
          statusCode: 0,
          message: 'No Internet connection',
          responseBody: '',
        ),
      );
    } catch (e) {
      print('Unknown error during login: $e');
      return Left(ApiError(message: 'Failed to parse course data: $e'));
    }
  }

  Future<Either<ApiError, UserResponse>> SignUp(
    RegisterRequestModel model,
  ) async {
    try {
      final response = await dio.post(
        '/sign_up',
        queryParameters: {'user_type': 'child'},
        data: json.encode({...model.toJson(), 'user_type': 'child'}),
      );

      print('Status Code: ${response.statusCode}');
      print('Response Body: ${response.data}');

      return Right(UserResponse.fromJson(response.data));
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
      print('Unknown error during registration: $e');
      return Left(ApiError(message: 'Failed to parse user data: $e'));
    }
  }
}
