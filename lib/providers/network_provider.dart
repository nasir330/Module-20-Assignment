import 'dart:convert';
import 'package:image_picker/image_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:task_manager/core/enums/api_states.dart';
import 'package:task_manager/data/models/user_model.dart';
import 'package:task_manager/data/services/api_caller.dart';
import 'package:task_manager/data/utils/urls.dart';

class NetworkProvider extends ChangeNotifier {
  ApiStates _loginState = ApiStates.initial;
  ApiStates _registerState = ApiStates.initial;
  ApiStates _profileUpdateState = ApiStates.initial;
  String? _errorMessage;

  ApiStates get loginState => _loginState;
  ApiStates get registerState => _registerState;
  ApiStates get profileUpdateState => _profileUpdateState;
  String? get errorMessage => _errorMessage;

  Future<Map<String, dynamic>?> login({
    required String email,
    required String password,
  }) async {
    Map<String, dynamic> requestBody = {"email": email, "password": password};
    final ApiResponse response = await ApiCaller.postRequest(
      url: Urls.loginUrl,
      body: requestBody,
    );
    if (response.isSuccess) {
      _loginState = ApiStates.success;
      notifyListeners();
      return {
        'user': UserModel.fromJson(response.responseData['data']),
        'token': response.responseData['token'],
      };
    } else {
      _loginState = ApiStates.error;
      _errorMessage = response.errorMessage ?? 'Login failed..!!';
      notifyListeners();
      return null;
    }
  }

  Future<Map<String, dynamic>?> register({
    required String email,
    required String firstName,
    required String lastName,
    required String mobile,
    required String password,
  }) async {
    _registerState = ApiStates.loading;
    _errorMessage = null;
    notifyListeners();

    Map<String, dynamic> requestBody = {
      "email": email,
      "firstName": firstName,
      "lastName": lastName,
      "mobile": mobile,
      "password": password,
    };
    final ApiResponse response = await ApiCaller.postRequest(
      url: Urls.registrationUrl,
      body: requestBody,
    );
    if (response.isSuccess) {
      _registerState = ApiStates.success;
      notifyListeners();
      return response.responseData;
      // return {
      //   'user': UserModel.fromJson(response.responseData['data']),
      //   'token': response.responseData['token'],
      // };
    } else {
      _loginState = ApiStates.error;
      _errorMessage = response.errorMessage ?? 'Registration failed..!!';
      notifyListeners();
      return null;
    }
  }

  Future<UserModel?> updateProfile({
    required String email,
    required String firstName,
    required String lastName,
    required String mobile,
    String? password,
    XFile? photo,
  }) async {
    _profileUpdateState = ApiStates.loading;
    _errorMessage = null;
    notifyListeners();

    final Map<String, dynamic> requestBody = {
      "email": email,
      "firstName": firstName,
      "lastName": lastName,
      "mobile": mobile,
    };

    if (password != null && password.isNotEmpty) {
      requestBody['password'] = password;
    }

    if (photo != null) {
      final bytes = await photo.readAsBytes();
      requestBody['photo'] = base64Encode(bytes);
    }

    final ApiResponse response = await ApiCaller.postRequest(
      url: Urls.updateProfileUrl,
      body: requestBody,
    );

    if (response.isSuccess) {
      _profileUpdateState = ApiStates.success;
      notifyListeners();
      return UserModel.fromJson(response.responseData['data']);
    } else {
      _profileUpdateState = ApiStates.error;
      _errorMessage =
          response.errorMessage ?? 'Profile update failed';
      notifyListeners();
      return null;
    }
  }

}
