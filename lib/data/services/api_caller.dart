import 'dart:convert';
import 'package:flutter/widgets.dart';
import 'package:http/http.dart';
import 'package:logger/logger.dart';
import 'package:task_manager/app.dart';
import 'package:task_manager/ui/controller/auth_controller.dart';

class ApiCaller {
  static final Logger _logger = Logger();
  static String? accessToken;
  static Future<ApiResponse> getRequest({required String url}) async {
    try {
      Uri uri = Uri.parse(url);
      _logRequest(url);
      Response response = await get(
        uri,
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
          'token': accessToken ?? '',
        },
      );
      _logResponse(url, response);
      final int statusCode = response.statusCode;
      final decodedData = jsonDecode(response.body);
      if (statusCode == 200) {
        return ApiResponse(
          responseStatus: statusCode,
          isSuccess: true,
          responseData: decodedData,
        );
      } else if (statusCode == 401) {
        await _moveToLogin();
        return ApiResponse(
          responseStatus: -1,
          isSuccess: false,
          responseData: null,
        );
      } else {
        return ApiResponse(
          responseStatus: statusCode,
          isSuccess: false,
          responseData: decodedData,
        );
      }
    } catch (e) {
      return ApiResponse(
        responseStatus: -1,
        isSuccess: false,
        responseData: null,
        errorMessage: e.toString(),
      );
    }
  }

  static Future<ApiResponse> postRequest({
    required String url,
    Map<String, dynamic>? body,
  }) async {
    try {
      Uri uri = Uri.parse(url);
      _logRequest(url, body: body);
      Response response = await post(
        uri,
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
          'token': accessToken ?? '',
        },
        body: body != null ? jsonEncode(body) : null,
      );
      _logResponse(url, response);

      final int statusCode = response.statusCode;
      final decodedData = jsonDecode(response.body);
      if (statusCode == 200 || statusCode == 201) {
        return ApiResponse(
          responseStatus: statusCode,
          isSuccess: true,
          responseData: decodedData,
        );
      } else if (statusCode == 401) {
        await _moveToLogin();
        return ApiResponse(
          responseStatus: -1,
          isSuccess: false,
          responseData: null,
        );
      } else {
        return ApiResponse(
          responseStatus: statusCode,
          isSuccess: false,
          responseData: decodedData,
        );
      }
    } catch (e) {
      return ApiResponse(
        responseStatus: -1,
        isSuccess: false,
        responseData: null,
        errorMessage: e.toString(),
      );
    }
  }

  static void _logRequest(String url, {Map<String, dynamic>? body}) {
    _logger.i(
      'Url => $url\n'
      'Request Body => $body\n',
    );
  }

  static void _logResponse(String url, Response response) {
    _logger.i(
      'Url => $url\n'
      'Status Code => ${response.statusCode}\n'
      'Body => ${response.body}\n',
    );
  }

  static Future<void> _moveToLogin() async {
    await AuthController.clearUserData();
    Navigator.pushNamedAndRemoveUntil(
      TaskManagerApp.navigator.currentContext!,
      '/Login',
      (predicate) => false,
    );
  }
}

class ApiResponse {
  final int responseStatus;
  final bool isSuccess;
  final dynamic responseData;
  final String? errorMessage;

  const ApiResponse({
    required this.responseStatus,
    required this.isSuccess,
    required this.responseData,
    this.errorMessage = 'Error Occurred..!',
  });
}
