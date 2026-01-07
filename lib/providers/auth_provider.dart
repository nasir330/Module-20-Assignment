import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:task_manager/core/enums/api_states.dart';
import 'package:task_manager/data/models/user_model.dart';

class AuthProvider extends ChangeNotifier{
  static String _accessTokenKey = 'token';
  static String _userModelKey = 'user-data';
  static String? _accessToken;
  static UserModel? _userModel;
  static String? _errorMessage;
  ApiStates _authState = ApiStates.initial;

  String? get accessToken => _accessToken;
  UserModel? get userModel => _userModel;
  ApiStates? get authState => _authState;
  String? get errorMessage => _errorMessage;
  bool get isLoggedIn => _accessToken !=null;

   Future saveUserData(UserModel model, String token) async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    await sharedPreferences.setString(_accessTokenKey, token);
    await sharedPreferences.setString(_userModelKey, jsonEncode(model.toJson()));
    _accessToken = token;
    _userModel = model;
    notifyListeners();
  }

  Future loadUserData() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    String? token= sharedPreferences.getString(_accessTokenKey);
    if(token != null){
      _accessToken = token;
      String? userData = sharedPreferences.getString(_userModelKey);
      _userModel= UserModel.fromJson(jsonDecode(userData!));
    }
    notifyListeners();
  }

  Future<void> updateUserData(UserModel model) async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    await sharedPreferences.setString(_userModelKey, jsonEncode(model.toJson()));
    notifyListeners();
  }


  Future<bool> checkLoginStatus() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    String? token = sharedPreferences.getString(_accessTokenKey);
    return token != null;
  }

   Future<void> logOut() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    await sharedPreferences.clear();
    _accessToken = null;
    _userModel = null;
    _authState = ApiStates.initial;
    notifyListeners();
  }

  void setLoading(){
     _authState = ApiStates.loading;
     notifyListeners();
  }
  void setSuccess(){
    _authState = ApiStates.success;
    notifyListeners();
  }
  void setError(){
    _authState = ApiStates.error;
    notifyListeners();
  }
  void resetState(){
    _authState = ApiStates.initial;
    _errorMessage = null;
    notifyListeners();
  }

}