import 'dart:convert';
import 'dart:developer';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:kids_app/const/strings.dart';
import 'package:kids_app/model/CourseEnrollment_model.dart';

import 'package:kids_app/model/StripeCheckout_model.dart';
import 'package:kids_app/model/payment_process_model.dart';
import 'package:kids_app/model/paymentwithstripe_model.dart';
import 'package:kids_app/model/pin_code_model.dart';
import 'package:kids_app/model/pin_code_request_body.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../model/erorr.dart';

class CourseEnrollmentService {
  late Dio dio;

  CourseEnrollmentService() {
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

  Future<Either<ApiError, PinCodeModelResponse>> pinCode(
    PinCodeRequestBody model,
  ) async {
    try {
      final response = await dio.post('/verify_pin_code', data: model.toJson());

      print('Status Code: ${response.statusCode}');
      print('Response Body: ${response.data}');

      return Right(PinCodeModelResponse.fromJson(response.data));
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

  Future<Either<ApiError, PaymentResponse>> payprocess(
    PaymentRequest model,
  ) async {
    try {
      final response = await dio.post('/payment', data: model.toJson());

      print('Status Code: ${response.statusCode}');
      print('Response Body: ${response.data}');

      return Right(PaymentResponse.fromJson(response.data));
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

  Future<Either<ApiError, CourseEnrollmentResponse>> getCheckout(
    int courseId,
  ) async {
    try {
      final response = await dio.get(
        '/checkout',
        queryParameters: {'course_id': courseId},
      );
      return Right(CourseEnrollmentResponse.fromJson(response.data));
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

  Future<Either<ApiError, StripeCheckoutResponse>> launchStripeCheckout(
    int courseId,
  ) async {
    try {
      final response = await dio.post(
        '/payment',
        queryParameters: {'course_id': courseId},
      );
      return Right(StripeCheckoutResponse.fromJson(response.data));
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
